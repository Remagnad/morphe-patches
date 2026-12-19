package q4;

import android.text.TextUtils;
import androidx.appcompat.widget.AppCompatRadioButton;
import com.android.homescreen.settings.CoverMainSyncSettingsActivity;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.concurrent.TimeUnit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f20561e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f20562h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ CoverMainSyncSettingsActivity f20563i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(CoverMainSyncSettingsActivity coverMainSyncSettingsActivity, Continuation continuation) {
        super(2, continuation);
        this.f20563i = coverMainSyncSettingsActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f20563i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:89:0x017a  */
    /* JADX WARN: Code duplicated, block: B:91:0x0184 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:94:0x0189  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean zIsChecked;
        long jConvert;
        String str;
        q8.g gVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20562h;
        mm.n nVar = mm.n.f17980a;
        CoverMainSyncSettingsActivity coverMainSyncSettingsActivity = this.f20563i;
        if (i6 != 0) {
            if (i6 == 1) {
                zIsChecked = this.f20561e;
                uh.a.l0(obj);
            } else if (i6 == 2) {
                uh.a.l0(obj);
                coverMainSyncSettingsActivity = coverMainSyncSettingsActivity;
                coverMainSyncSettingsActivity.setResult(-1);
                gVar = coverMainSyncSettingsActivity.honeySpaceComponentManager;
                if (gVar != null) {
                    gi.k.Z("honeySpaceComponentManager");
                    throw null;
                }
                this.f20562h = 3;
                if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(gVar, 0, this, 1, null) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                coverMainSyncSettingsActivity = coverMainSyncSettingsActivity;
            }
            coverMainSyncSettingsActivity.finish();
            return nVar;
        }
        uh.a.l0(obj);
        w8.c0 c0Var = coverMainSyncSettingsActivity.f4778n;
        if (c0Var == null) {
            gi.k.Z("binding");
            throw null;
        }
        zIsChecked = ((AppCompatRadioButton) c0Var.f24820l).isChecked();
        CommonSettingsDataSource commonSettingsDataSourceI = coverMainSyncSettingsActivity.i();
        this.f20561e = zIsChecked;
        this.f20562h = 1;
        if (commonSettingsDataSourceI.save(CommonSettingsDataSource.Constants.KEY_COVER_MAIN_SYNC, zIsChecked, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        SALogging sALogging = coverMainSyncSettingsActivity.saLogging;
        if (sALogging == null) {
            gi.k.Z("saLogging");
            throw null;
        }
        SALogging.insertEventLog$default(sALogging, this.f20563i, SALogging.Constants.Screen.SETTINGS_COVER_MIRRORING, SALogging.Constants.Event.CLICK_COVER_MIRRORING_APPLY, 0L, zIsChecked ? "1" : "2", null, 40, null);
        StateFlow<String> coverMainSyncTime = coverMainSyncSettingsActivity.i().getCoverMainSyncTime();
        String value = coverMainSyncTime != null ? coverMainSyncTime.getValue() : null;
        w8.c0 c0Var2 = coverMainSyncSettingsActivity.f4778n;
        if (c0Var2 == null) {
            gi.k.Z("binding");
            throw null;
        }
        if (!((AppCompatRadioButton) c0Var2.f24820l).isChecked() && value != null && !TextUtils.isEmpty(value)) {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy/MM/dd");
            String str2 = simpleDateFormat.format(new Date());
            gi.k.l(str2, "currentDate");
            try {
                jConvert = TimeUnit.DAYS.convert(simpleDateFormat.parse(str2).getTime() - simpleDateFormat.parse(value).getTime(), TimeUnit.MILLISECONDS);
            } catch (Exception unused) {
                jConvert = -1;
            }
            int i10 = (int) jConvert;
            SALogging sALogging2 = coverMainSyncSettingsActivity.saLogging;
            if (sALogging2 == null) {
                gi.k.Z("saLogging");
                throw null;
            }
            if (i10 == 0) {
                str = "1";
            } else {
                if (1 <= i10 && i10 < 7) {
                    str = "2";
                } else {
                    if (7 <= i10 && i10 < 30) {
                        str = "3";
                    } else {
                        if (30 <= i10 && i10 < 90) {
                            str = "4";
                        } else {
                            if (90 <= i10 && i10 < 180) {
                                str = SALogging.Constants.Detail.ITEM_CLICK_HOTSEAT_FOLDER;
                            } else {
                                str = i10 > 179 ? SALogging.Constants.Detail.ITEM_CLICK_APP_FOLDER : "7";
                            }
                        }
                    }
                }
            }
            SALogging.insertEventLog$default(sALogging2, coverMainSyncSettingsActivity, SALogging.Constants.Screen.SETTINGS_COVER_MIRRORING, SALogging.Constants.Event.CLICK_COVER_MIRRORING_USED_PERIOD, 0L, str, null, 40, null);
        }
        if (zIsChecked) {
            this.f20562h = 2;
            String str3 = new SimpleDateFormat("yyyy/MM/dd").format(new Date(System.currentTimeMillis()));
            CommonSettingsDataSource commonSettingsDataSourceI2 = coverMainSyncSettingsActivity.i();
            gi.k.l(str3, "currentDate");
            Object objSave = commonSettingsDataSourceI2.save(CommonSettingsDataSource.Constants.KEY_COVER_MAIN_SYNC_TIME, str3, this);
            if (objSave != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objSave = nVar;
            }
            if (objSave == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        coverMainSyncSettingsActivity.setResult(-1);
        gVar = coverMainSyncSettingsActivity.honeySpaceComponentManager;
        if (gVar != null) {
            gi.k.Z("honeySpaceComponentManager");
            throw null;
        }
        this.f20562h = 3;
        if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(gVar, 0, this, 1, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        coverMainSyncSettingsActivity.finish();
        return nVar;
    }
}
