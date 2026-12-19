package q7;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final enum t extends u {
    public t() {
        super("VALUE", 1);
    }

    @Override // p7.d
    public final Object apply(Object obj) {
        return ((Map.Entry) obj).getValue();
    }
}
