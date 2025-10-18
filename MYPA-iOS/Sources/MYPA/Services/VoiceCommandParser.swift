import Foundation
import NaturalLanguage

class VoiceCommandParser {
    static let shared = VoiceCommandParser()
    
    private init() {}
    
    func parseCommand(_ text: String) -> ParsedCommand? {
        let lowercased = text.lowercased()
        
        if lowercased.contains("remind me") || lowercased.contains("reminder") || lowercased.contains("task") {
            return parseTaskCreation(from: text)
        }
        
        if lowercased.contains("schedule") || lowercased.contains("meeting") || lowercased.contains("appointment") {
            return parseScheduleCreation(from: text)
        }
        
        return nil
    }
    
    private func parseTaskCreation(from text: String) -> ParsedCommand? {
        var title = ""
        var dueDate: Date?
        
        let patterns = [
            "remind me to (.+?) (tomorrow|today|tonight|at|on)",
            "remind me to (.+)",
            "create a task (.+?) (tomorrow|today|tonight|at|on)",
            "create a task (.+)",
            "add task (.+)"
        ]
        
        for pattern in patterns {
            if let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive),
               let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)),
               let titleRange = Range(match.range(at: 1), in: text) {
                title = String(text[titleRange]).trimmingCharacters(in: .whitespacesAndNewlines)
                break
            }
        }
        
        if title.isEmpty {
            title = text.replacingOccurrences(of: "remind me to ", with: "", options: .caseInsensitive)
                .replacingOccurrences(of: "create a task ", with: "", options: .caseInsensitive)
                .replacingOccurrences(of: "add task ", with: "", options: .caseInsensitive)
                .trimmingCharacters(in: .whitespacesAndNewlines)
        }
        
        dueDate = extractDate(from: text)
        
        guard !title.isEmpty else { return nil }
        
        return ParsedCommand(type: .createTask, title: title, dueDate: dueDate)
    }
    
    private func parseScheduleCreation(from text: String) -> ParsedCommand? {
        var title = ""
        var dueDate: Date?
        
        let patterns = [
            "schedule (.+?) (tomorrow|today|tonight|at|on)",
            "schedule (.+)",
            "meeting (.+?) (tomorrow|today|tonight|at|on)",
            "meeting (.+)"
        ]
        
        for pattern in patterns {
            if let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive),
               let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)),
               let titleRange = Range(match.range(at: 1), in: text) {
                title = String(text[titleRange]).trimmingCharacters(in: .whitespacesAndNewlines)
                break
            }
        }
        
        if title.isEmpty {
            title = text.replacingOccurrences(of: "schedule ", with: "", options: .caseInsensitive)
                .replacingOccurrences(of: "meeting ", with: "", options: .caseInsensitive)
                .trimmingCharacters(in: .whitespacesAndNewlines)
        }
        
        dueDate = extractDate(from: text)
        
        guard !title.isEmpty else { return nil }
        
        return ParsedCommand(type: .createSchedule, title: title, dueDate: dueDate)
    }
    
    private func extractDate(from text: String) -> Date? {
        let lowercased = text.lowercased()
        let calendar = Calendar.current
        var dateComponents = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: Date())
        
        if lowercased.contains("tomorrow") {
            dateComponents.day! += 1
            dateComponents.hour = 9
            dateComponents.minute = 0
            return calendar.date(from: dateComponents)
        }
        
        if lowercased.contains("today") || lowercased.contains("tonight") {
            if lowercased.contains("tonight") {
                dateComponents.hour = 19
                dateComponents.minute = 0
            } else {
                dateComponents.hour = 9
                dateComponents.minute = 0
            }
            return calendar.date(from: dateComponents)
        }
        
        if let timeMatch = extractTime(from: text) {
            dateComponents.hour = timeMatch.hour
            dateComponents.minute = timeMatch.minute
            return calendar.date(from: dateComponents)
        }
        
        return nil
    }
    
    private func extractTime(from text: String) -> (hour: Int, minute: Int)? {
        let timePatterns = [
            "at (\\d{1,2}):(\\d{2}) ?(am|pm)?",
            "at (\\d{1,2}) ?(am|pm)"
        ]
        
        for pattern in timePatterns {
            if let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive),
               let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)) {
                
                if let hourRange = Range(match.range(at: 1), in: text),
                   let hour = Int(text[hourRange]) {
                    
                    var minute = 0
                    if match.numberOfRanges > 2, let minuteRange = Range(match.range(at: 2), in: text) {
                        minute = Int(text[minuteRange]) ?? 0
                    }
                    
                    var adjustedHour = hour
                    if match.numberOfRanges > 3 || match.numberOfRanges > 2 {
                        let lastRangeIndex = match.numberOfRanges - 1
                        if let periodRange = Range(match.range(at: lastRangeIndex), in: text) {
                            let period = String(text[periodRange]).lowercased()
                            if period == "pm" && hour < 12 {
                                adjustedHour += 12
                            } else if period == "am" && hour == 12 {
                                adjustedHour = 0
                            }
                        }
                    }
                    
                    return (adjustedHour, minute)
                }
            }
        }
        
        return nil
    }
}

struct ParsedCommand {
    enum CommandType {
        case createTask
        case createSchedule
    }
    
    let type: CommandType
    let title: String
    let dueDate: Date?
}
