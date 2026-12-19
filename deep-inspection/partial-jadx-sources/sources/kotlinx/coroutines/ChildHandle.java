package kotlinx.coroutines;

/* JADX INFO: loaded from: classes2.dex */
public interface ChildHandle extends DisposableHandle {

    public static final class DefaultImpls {
        public static /* synthetic */ void getParent$annotations() {
        }
    }

    boolean childCancelled(Throwable th2);

    Job getParent();
}
