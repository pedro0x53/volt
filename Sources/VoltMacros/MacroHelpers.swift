import SwiftSyntax

extension StringLiteralExprSyntax {
    var stringValue: String? {
        var result = ""
        for segment in segments {
            guard let strSegment = segment.as(StringSegmentSyntax.self) else { return nil }
            result += strSegment.content.text
        }
        return result
    }
}
