package bn;

/* JADX INFO: loaded from: classes2.dex */
public interface f extends b, mm.a {
    boolean isExternal();

    boolean isInfix();

    boolean isInline();

    boolean isOperator();

    @Override // bn.b
    boolean isSuspend();
}
