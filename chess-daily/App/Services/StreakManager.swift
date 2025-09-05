import Foundation

final class StreakManager {
    private let lastKey = "streak.lastDate"
    private let countKey = "streak.count"
    private let calendar = Calendar.current
    private let defaults = UserDefaults.standard

    func updateStreakOnSolve(today: Date = Date()) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let todayStr = formatter.string(from: today)
        let lastStr = defaults.string(forKey: lastKey)

        var count = defaults.integer(forKey: countKey)

        if let lastStr = lastStr, let lastDate = formatter.date(from: lastStr) {
            if calendar.isDate(today, inSameDayAs: lastDate) {
                // already counted today
            } else if let yday = calendar.date(byAdding: .day, value: -1, to: today),
                      calendar.isDate(yday, inSameDayAs: lastDate) {
                count += 1
            } else {
                count = 1
            }
        } else {
            count = 1
        }

        defaults.set(todayStr, forKey: lastKey)
        defaults.set(count, forKey: countKey)
    }

    func currentStreak() -> Int {
        return defaults.integer(forKey: countKey)
    }
}
