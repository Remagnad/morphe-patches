package v8;

import android.content.Intent;
import android.content.res.Configuration;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.IconBaseInfo;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Configuration f24330e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f24331h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f24332i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f24332i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f24332i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((Intent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:31:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:33:0x00d7 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:36:0x00e6 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:37:0x00e7  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Configuration configuration;
        Configuration configuration2;
        String strM;
        MutableSharedFlow mutableSharedFlow;
        Configuration configuration3;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24331h;
        mm.n nVar = mm.n.f17980a;
        i0 i0Var = this.f24332i;
        if (i6 != 0) {
            if (i6 == 1) {
                configuration2 = this.f24330e;
                uh.a.l0(obj);
            } else {
                if (i6 == 2) {
                    configuration2 = this.f24330e;
                    uh.a.l0(obj);
                    configuration = configuration2;
                    i0Var.D = configuration.densityDpi;
                    if (i0.i(i0Var, configuration)) {
                        i0Var.G = configuration.mnc;
                        i0Var.H = configuration.mcc;
                        strM = android.support.v4.media.e.m("changing network code, mnc: ", i0Var.G, ", mcc: ", i0Var.H);
                        this.f24330e = configuration;
                        this.f24331h = 3;
                        if (i0Var.p(strM, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        mutableSharedFlow = i0Var.f24311r;
                        this.f24330e = configuration;
                        this.f24331h = 4;
                        if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        configuration3 = configuration;
                    }
                    i0Var.E = configuration.semDisplayDeviceType;
                    return nVar;
                }
                if (i6 == 3) {
                    Configuration configuration4 = this.f24330e;
                    uh.a.l0(obj);
                    configuration = configuration4;
                    mutableSharedFlow = i0Var.f24311r;
                    this.f24330e = configuration;
                    this.f24331h = 4;
                    if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    configuration3 = configuration;
                } else {
                    if (i6 != 4) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    configuration3 = this.f24330e;
                    uh.a.l0(obj);
                }
            }
            configuration = configuration3;
            i0Var.E = configuration.semDisplayDeviceType;
            return nVar;
        }
        uh.a.l0(obj);
        configuration = i0Var.f24300e.getResources().getConfiguration();
        LogTagBuildersKt.info(i0Var, "ACTION_CONFIGURATION_CHANGED: " + i0Var.D + " -> " + configuration.densityDpi);
        if (configuration.densityDpi != i0Var.D) {
            IconBaseInfo iconBaseInfo = IconBaseInfo.INSTANCE;
            if (iconBaseInfo.updateHoneySpaceIconDensity(i0Var.f24300e) && i0.j(i0Var, configuration)) {
                i0Var.F = iconBaseInfo.getIconDensity();
                this.f24330e = configuration;
                this.f24331h = 1;
                if (i0Var.p("changing icon density dpi", this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                configuration2 = configuration;
            }
            i0Var.D = configuration.densityDpi;
            if (i0.i(i0Var, configuration)) {
                i0Var.G = configuration.mnc;
                i0Var.H = configuration.mcc;
                strM = android.support.v4.media.e.m("changing network code, mnc: ", i0Var.G, ", mcc: ", i0Var.H);
                this.f24330e = configuration;
                this.f24331h = 3;
                if (i0Var.p(strM, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                mutableSharedFlow = i0Var.f24311r;
                this.f24330e = configuration;
                this.f24331h = 4;
                if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                configuration3 = configuration;
                configuration = configuration3;
            }
        } else if (i0.i(i0Var, configuration)) {
            i0Var.G = configuration.mnc;
            i0Var.H = configuration.mcc;
            strM = android.support.v4.media.e.m("changing network code, mnc: ", i0Var.G, ", mcc: ", i0Var.H);
            this.f24330e = configuration;
            this.f24331h = 3;
            if (i0Var.p(strM, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            mutableSharedFlow = i0Var.f24311r;
            this.f24330e = configuration;
            this.f24331h = 4;
            if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            configuration3 = configuration;
            configuration = configuration3;
        }
        i0Var.E = configuration.semDisplayDeviceType;
        return nVar;
        MutableSharedFlow mutableSharedFlow2 = i0Var.f24311r;
        this.f24330e = configuration2;
        this.f24331h = 2;
        if (mutableSharedFlow2.emit(nVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        configuration = configuration2;
        i0Var.D = configuration.densityDpi;
        if (i0.i(i0Var, configuration)) {
            i0Var.G = configuration.mnc;
            i0Var.H = configuration.mcc;
            strM = android.support.v4.media.e.m("changing network code, mnc: ", i0Var.G, ", mcc: ", i0Var.H);
            this.f24330e = configuration;
            this.f24331h = 3;
            if (i0Var.p(strM, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            mutableSharedFlow = i0Var.f24311r;
            this.f24330e = configuration;
            this.f24331h = 4;
            if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            configuration3 = configuration;
            configuration = configuration3;
        }
        i0Var.E = configuration.semDisplayDeviceType;
        return nVar;
    }
}
