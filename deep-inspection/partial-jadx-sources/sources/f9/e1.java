package f9;

import com.honeyspace.sdk.source.entity.PackageOperation;
import java.util.Timer;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class e1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ p1 f10500e;

    public e1(p1 p1Var) {
        this.f10500e = p1Var;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        PackageOperation packageOperation = (PackageOperation) obj;
        boolean z2 = packageOperation instanceof PackageOperation.Added;
        p1 p1Var = this.f10500e;
        if (z2) {
            new Timer().schedule(new d1(p1Var, p1.access$packageNameToInformantKey(p1Var, ((PackageOperation.Added) packageOperation).getPackageName())), 1000L);
        } else if (packageOperation instanceof PackageOperation.Removed) {
            String strAccess$packageNameToInformantKey = p1.access$packageNameToInformantKey(p1Var, ((PackageOperation.Removed) packageOperation).getPackageName());
            p1.access$removeDynamicSearchable(p1Var, strAccess$packageNameToInformantKey);
            p1Var.a(strAccess$packageNameToInformantKey);
        } else if (packageOperation instanceof PackageOperation.Changed) {
            p1Var.a(p1.access$packageNameToInformantKey(p1Var, ((PackageOperation.Changed) packageOperation).getPackageName()));
        }
        return mm.n.f17980a;
    }
}
