package m7;

/* JADX INFO: loaded from: classes.dex */
public enum e {
    /* JADX INFO: Fake field, exist only in values array */
    CONFIG_DEFAULT(h7.a.CONFIG_PROGRESS_ILLUSTRATION_DEFAULT),
    /* JADX INFO: Fake field, exist only in values array */
    CONFIG_ACCOUNT(h7.a.CONFIG_PROGRESS_ILLUSTRATION_ACCOUNT),
    /* JADX INFO: Fake field, exist only in values array */
    CONFIG_CONNECTION(h7.a.CONFIG_PROGRESS_ILLUSTRATION_CONNECTION),
    /* JADX INFO: Fake field, exist only in values array */
    CONFIG_UPDATE(h7.a.CONFIG_PROGRESS_ILLUSTRATION_UPDATE);

    e(h7.a aVar) {
        if (aVar.f12785h != 8) {
            throw new IllegalArgumentException("Illustration progress only allow illustration resource");
        }
    }
}
