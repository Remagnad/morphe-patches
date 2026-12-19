package xd;

import android.view.View;
import com.honeyspace.sdk.source.entity.GestureMoveHintData;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25605e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25606h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25606h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        y yVar = new y(this.f25606h, continuation);
        yVar.f25605e = obj;
        return yVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        y yVar = (y) create((GestureMoveHintData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        yVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0089 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x008b  */
    /* JADX WARN: Code duplicated, block: B:35:0x008d  */
    /* JADX WARN: Code duplicated, block: B:37:0x0090  */
    /* JADX WARN: Code duplicated, block: B:39:0x0094  */
    /* JADX WARN: Code duplicated, block: B:40:0x0096  */
    /* JADX WARN: Code duplicated, block: B:42:0x0099  */
    /* JADX WARN: Code duplicated, block: B:45:0x009f  */
    /* JADX WARN: Code duplicated, block: B:46:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:48:0x00a4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:49:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:50:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:53:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:57:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:59:0x00ba  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        View childAt;
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        GestureMoveHintData gestureMoveHintData = (GestureMoveHintData) this.f25605e;
        NavigationBarGesturesLayout navigationBarGesturesLayout = this.f25606h.J;
        if (navigationBarGesturesLayout == null) {
            gi.k.Z("navigationBarGesturesLayout");
            throw null;
        }
        int id2 = gestureMoveHintData.getId();
        int distanceX = gestureMoveHintData.getDistanceX();
        int distanceY = gestureMoveHintData.getDistanceY();
        long duration = gestureMoveHintData.getDuration();
        if (((Number) navigationBarGesturesLayout.f7209x.mo181invoke()).intValue() == 1) {
            ud.a aVar = navigationBarGesturesLayout.f7208v;
            if (aVar == null) {
                gi.k.Z("dataBinding");
                throw null;
            }
            childAt = aVar.f23787j.getChildAt(0);
        } else {
            ud.a aVar2 = navigationBarGesturesLayout.f7208v;
            if (aVar2 == null) {
                gi.k.Z("dataBinding");
                throw null;
            }
            childAt = aVar2.f23787j.getChildAt(id2 * 2);
        }
        View view = childAt;
        int i6 = navigationBarGesturesLayout.f7202p;
        if (i6 != 1) {
            double d3 = distanceX;
            double d5 = distanceY;
            int i10 = 2;
            if (d3 == 0.0d) {
                if (d3 == 0.0d) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (z2) {
                    if (d5 == 0.0d) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    if (!z10) {
                        i10 = 1;
                    }
                }
                if (d5 == 0.0d) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                if (z3) {
                    if (d3 == 0.0d) {
                        z9 = true;
                    } else {
                        z9 = false;
                    }
                    if (z9) {
                        i10 = 0;
                    }
                } else {
                    i10 = 0;
                }
            } else {
                if (d5 == 0.0d) {
                    if (d3 == 0.0d) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                    if (z2) {
                        if (d5 == 0.0d) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                        if (!z10) {
                            i10 = 1;
                        }
                    }
                    if (d5 == 0.0d) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                    if (z3) {
                        i10 = 0;
                    } else {
                        if (d3 == 0.0d) {
                            z9 = true;
                        } else {
                            z9 = false;
                        }
                        if (z9) {
                            i10 = 0;
                        }
                    }
                } else {
                    if (Math.tan(Math.toRadians(i6 == 2 ? 10.0d : 30.0d)) < d5 / Math.abs(d3)) {
                        i10 = 1;
                    }
                }
            }
            navigationBarGesturesLayout.f7202p = i10;
            if (i10 != 0) {
                if (navigationBarGesturesLayout.B.isActive()) {
                    Job.DefaultImpls.cancel$default((Job) navigationBarGesturesLayout.B, (CancellationException) null, 1, (Object) null);
                    navigationBarGesturesLayout.B = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
                }
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().plus(navigationBarGesturesLayout.B)), null, null, new g(navigationBarGesturesLayout, distanceX, distanceY, view, id2, duration, null), 3, null);
            }
        } else {
            if (navigationBarGesturesLayout.B.isActive()) {
                Job.DefaultImpls.cancel$default((Job) navigationBarGesturesLayout.B, (CancellationException) null, 1, (Object) null);
                navigationBarGesturesLayout.B = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
            }
            BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().plus(navigationBarGesturesLayout.B)), null, null, new g(navigationBarGesturesLayout, distanceX, distanceY, view, id2, duration, null), 3, null);
        }
        return mm.n.f17980a;
    }
}
