# MuseScore Studio rules for muse/tools/agents/check.cmake; the shared ones are
# in muse/tools/agents/rules/. Syntax: muse/tools/agents/diff_rules.cmake

muse_rule(staff2track warning "use staff2track() / track2staff() instead of VOICES arithmetic"
    FILES "^src/.*\\.(h|cpp)$" CODE_ONLY
    LINE "([a-zA-Z_)] *\\* *VOICES([^A-Z_]|$)|(^|[^A-Z_])VOICES *\\* *[a-zA-Z_(])" NOT_LINE "staff2track")
muse_rule(enum-as-int error "write enums to the score file by name (TConv), not as int"
    FILES "^src/engraving/rw/.*\\.cpp$" CODE_ONLY
    LINE "xml\\.tag\\(.*(static_cast<int>\\(|[^a-zA-Z_]int\\()")
muse_rule(element-cast warning "use toNote(), toChord()... instead of a C-style cast"
    FILES "^src/(engraving|notation|importexport)/.*\\.(h|cpp)$" CODE_ONLY
    LINE "\\((const )?(Note|Chord|Rest|ChordRest|Segment|Measure|EngravingItem|Spanner|Slur|Tie|Beam|Tuplet|System|Page)\\*\\)")
