package jc;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.common.model.ChangeDialer;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15357e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f15358h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f15359i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f15360j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15361k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f15362l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(HotseatViewModel hotseatViewModel, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f15361k = hotseatViewModel;
        this.f15362l = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p0 p0Var = new p0(this.f15361k, this.f15362l, continuation);
        p0Var.f15360j = obj;
        return p0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p0) create((Outcome) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:70:0x020d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:78:0x0266  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        Integer num;
        int i6;
        HotseatViewModel hotseatViewModel;
        DisplayType displayTypeF;
        um.a aVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f15359i;
        HotseatViewModel hotseatViewModel2 = this.f15361k;
        if (i10 != 0) {
            if (i10 == 1) {
                i6 = this.f15358h;
                hotseatViewModel = this.f15357e;
                num = (Integer) this.f15360j;
                uh.a.l0(obj);
                hotseatViewModel.f7004q.saveCurrentSetDialerPref(i6, hotseatViewModel.F());
                displayTypeF = hotseatViewModel.F();
                this.f15360j = num;
                this.f15357e = null;
                this.f15359i = 2;
                if (HotseatViewModel.p(hotseatViewModel, i6, displayTypeF, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            LogTagBuildersKt.info(hotseatViewModel2, "load hotseat succeeded(" + hotseatViewModel2.f7000o.getName() + ", isTaskbarChild=" + hotseatViewModel2.X + ")");
            hotseatViewModel2.f6991j0.setValue(Boxing.boxBoolean(false));
            hotseatViewModel2.f6990j.runPendingPackageOperation(hotseatViewModel2.M, ViewModelKt.getViewModelScope(hotseatViewModel2), new r(1, hotseatViewModel2));
            if (this.f15362l && !hotseatViewModel2.X) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel2), null, null, new o0(hotseatViewModel2, null), 3, null);
            }
            aVar = hotseatViewModel2.f7013u0;
            if (aVar != null) {
                aVar.mo181invoke();
                hotseatViewModel2.f7013u0 = null;
            }
        } else {
            uh.a.l0(obj);
            Outcome outcome = (Outcome) this.f15360j;
            if (outcome instanceof Outcome.Start) {
                hotseatViewModel2.f6991j0.setValue(Boolean.TRUE);
                hotseatViewModel2.P.clear();
                hotseatViewModel2.f6990j.clearJobs();
                LogTagBuildersKt.info(hotseatViewModel2, "load hotseat start(" + hotseatViewModel2.f7000o.getName() + ", isTaskbarChild=" + hotseatViewModel2.X + ")");
            } else if (outcome instanceof Outcome.Success) {
                ArrayList arrayList = hotseatViewModel2.P;
                if (hotseatViewModel2.L() < arrayList.size()) {
                    z2 = true;
                    break;
                }
                Iterator it = arrayList.iterator();
                int i11 = 0;
                while (true) {
                    if (!it.hasNext()) {
                        z2 = false;
                        break;
                    }
                    Object next = it.next();
                    int i12 = i11 + 1;
                    if (i11 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    if (i11 != ((fc.i) next).c()) {
                        z2 = true;
                        break;
                    }
                    i11 = i12;
                }
                ArrayList arrayList2 = hotseatViewModel2.P;
                if (z2) {
                    ArrayList arrayList3 = new ArrayList();
                    ArrayList arrayList4 = new ArrayList();
                    int i13 = 0;
                    for (Object obj2 : arrayList2) {
                        int i14 = i13 + 1;
                        if (i13 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        fc.i iVar = (fc.i) obj2;
                        if (i13 < hotseatViewModel2.L()) {
                            arrayList3.add(iVar);
                        } else if (iVar instanceof fc.d) {
                            if (!arrayList3.isEmpty()) {
                                arrayList4.add(((fc.i) nm.l.B0(arrayList3)).b());
                            }
                            arrayList3.add(iVar);
                        } else {
                            arrayList4.add(iVar.b());
                        }
                        i13 = i14;
                    }
                    if (!arrayList4.isEmpty()) {
                        LogTagBuildersKt.warn(hotseatViewModel2, "adjust to max size. update : " + arrayList3 + ", exceed : " + arrayList4);
                        arrayList2.clear();
                        arrayList2.addAll(arrayList3);
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel2), null, null, new v0(hotseatViewModel2, arrayList4, null), 3, null);
                    }
                    HotseatViewModel.j0(this.f15361k, true, true, null, true, null, false, 52);
                } else {
                    HotseatViewModel.j0(this.f15361k, true, false, null, true, null, false, 54);
                }
                if (hotseatViewModel2.f7019y.isDockedTaskbar().getValue().booleanValue()) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel2), null, null, new n0(hotseatViewModel2, null), 3, null);
                }
                PackageEventOperator.registerAppBadgeEvent$default(hotseatViewModel2.f6990j, arrayList2, ViewModelKt.getViewModelScope(hotseatViewModel2), hotseatViewModel2.M, 0, 8, null);
                CoroutineScope viewModelScope = ViewModelKt.getViewModelScope(hotseatViewModel2);
                PackageEventOperator packageEventOperator = hotseatViewModel2.f6990j;
                packageEventOperator.registerAppTimerEvent(arrayList2, viewModelScope);
                packageEventOperator.checkValidationForSecureFolder(arrayList2, new v(hotseatViewModel2, 6));
                ChangeDialer changeDialer = hotseatViewModel2.f7004q;
                if (changeDialer.isSupportChangeTDialer()) {
                    num = (Integer) hotseatViewModel2.f7006r.get(GlobalSettingKeys.INSTANCE.getDEFAULT_T_DIALER()).getValue();
                    if (num != null) {
                        int iIntValue = num.intValue();
                        if (changeDialer.needToChangeDialer(iIntValue, hotseatViewModel2.F())) {
                            DisplayType displayTypeF2 = hotseatViewModel2.F();
                            this.f15360j = num;
                            this.f15357e = hotseatViewModel2;
                            this.f15358h = iIntValue;
                            this.f15359i = 1;
                            if (HotseatViewModel.c(hotseatViewModel2, iIntValue, displayTypeF2, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            i6 = iIntValue;
                            hotseatViewModel = hotseatViewModel2;
                            hotseatViewModel.f7004q.saveCurrentSetDialerPref(i6, hotseatViewModel.F());
                            displayTypeF = hotseatViewModel.F();
                            this.f15360j = num;
                            this.f15357e = null;
                            this.f15359i = 2;
                            if (HotseatViewModel.p(hotseatViewModel, i6, displayTypeF, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    }
                }
                LogTagBuildersKt.info(hotseatViewModel2, "load hotseat succeeded(" + hotseatViewModel2.f7000o.getName() + ", isTaskbarChild=" + hotseatViewModel2.X + ")");
                hotseatViewModel2.f6991j0.setValue(Boxing.boxBoolean(false));
                hotseatViewModel2.f6990j.runPendingPackageOperation(hotseatViewModel2.M, ViewModelKt.getViewModelScope(hotseatViewModel2), new r(1, hotseatViewModel2));
                if (this.f15362l) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel2), null, null, new o0(hotseatViewModel2, null), 3, null);
                }
                aVar = hotseatViewModel2.f7013u0;
                if (aVar != null) {
                    aVar.mo181invoke();
                    hotseatViewModel2.f7013u0 = null;
                }
            } else if (outcome instanceof Outcome.Failure) {
                hotseatViewModel2.f6991j0.setValue(Boxing.boxBoolean(false));
                hotseatViewModel2.f7013u0 = null;
                LogTagBuildersKt.errorInfo(hotseatViewModel2, "load hotseat items failed(" + hotseatViewModel2.f7000o.getName() + ", isTaskbarChild=" + hotseatViewModel2.X + ") " + k9.c.S0(((Outcome.Failure) outcome).getE()));
            } else if (outcome instanceof Outcome.Progress) {
                if (!((Boolean) hotseatViewModel2.f6991j0.getValue()).booleanValue()) {
                    hotseatViewModel2.f6991j0.setValue(Boolean.TRUE);
                    hotseatViewModel2.P.clear();
                    hotseatViewModel2.f6990j.clearJobs();
                }
                fc.i iVar2 = (fc.i) ((Outcome.Progress) outcome).getData();
                if (iVar2 != null) {
                    if (iVar2 instanceof fc.f) {
                        ((fc.f) iVar2).f10981j.getFolderEvent().setRemoveFolder(new q(hotseatViewModel2, 4));
                    }
                    if (iVar2 instanceof fc.d) {
                        ((fc.d) iVar2).f10977j.getLabel().setValue(hotseatViewModel2.f6983e.getResources().getString(R.string.apps_button_label));
                    }
                    hotseatViewModel2.t(-1, iVar2);
                    LogTagBuildersKt.info(hotseatViewModel2, "load hotseat progress(" + iVar2 + ")");
                }
                LogTagBuildersKt.info(hotseatViewModel2, "load hotseat progress(" + hotseatViewModel2.f7000o.getName() + ", isTaskbarChild=" + hotseatViewModel2.X + ")");
            } else {
                boolean z3 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return mm.n.f17980a;
    }
}
