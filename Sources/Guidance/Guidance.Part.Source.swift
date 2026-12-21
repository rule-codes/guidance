extension Guidance.Part {
    enum Source {
        case text(String)
        case read(() -> String)
    }
}
