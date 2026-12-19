package hl;

import com.honeyspace.common.utils.AppPickerUtils;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AppPickerActivity f13943e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(AppPickerActivity appPickerActivity, Continuation continuation) {
        super(2, continuation);
        this.f13943e = appPickerActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f13943e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((n) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = AppPickerActivity.f8132o;
        AppPickerActivity appPickerActivity = this.f13943e;
        appPickerActivity.getClass();
        Boolean boolValueOf = Boolean.valueOf(AppPickerUtils.INSTANCE.isFolderOpened());
        n nVar = null;
        if (!(!boolValueOf.booleanValue())) {
            boolValueOf = null;
        }
        n nVar2 = n.f17980a;
        if (boolValueOf != null) {
            boolValueOf.booleanValue();
            appPickerActivity.j(appPickerActivity);
            nVar = nVar2;
        }
        if (nVar == null) {
            appPickerActivity.finishAfterTransition();
        }
        return nVar2;
    }
}
