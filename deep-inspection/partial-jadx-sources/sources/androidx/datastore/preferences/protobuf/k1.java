package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class k1 extends RuntimeException {
    public k1(String str) {
        super(str);
    }

    public k1() {
        super("Message was missing required fields.  (Lite runtime could not determine which fields were missing).");
    }
}
