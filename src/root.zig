const std = @import("std");

pub const EventKind = enum { message, status, unknown };

/// Classify a WhatsApp webhook payload by the fields it contains.
pub fn classify(payload: []const u8) EventKind {
    if (std.mem.indexOf(u8, payload, "\"messages\"") != null) return .message;
    if (std.mem.indexOf(u8, payload, "\"statuses\"") != null) return .status;
    return .unknown;
}

/// True when the payload looks like a delivery status update.
pub fn isStatus(payload: []const u8) bool {
    return classify(payload) == .status;
}

test "classifies messages" {
    try std.testing.expectEqual(EventKind.message, classify("{\"messages\":[]}"));
}

test "classifies statuses" {
    try std.testing.expectEqual(EventKind.status, classify("{\"statuses\":[]}"));
}

test "classifies unknown payloads" {
    try std.testing.expectEqual(EventKind.unknown, classify("{}"));
}
