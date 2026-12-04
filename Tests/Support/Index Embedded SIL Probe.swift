public import Index

#if !hasFeature(Embedded) || compiler(>=6.4)

    public enum _IndexEmbeddedSILProbe {}

    @inlinable
    public func _indexEmbeddedSILCrashRegressionProbe(
        _: borrowing Index::Index<_IndexEmbeddedSILProbe>
    ) {}

#endif
