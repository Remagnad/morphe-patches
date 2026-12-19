package q4;

import android.content.res.Resources;
import android.text.format.DateFormat;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.Toolbar;
import com.airbnb.lottie.LottieAnimationView;
import com.android.homescreen.settings.CoverMainSyncSettingsActivity;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.sec.android.app.launcher.R;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ CoverMainSyncSettingsActivity f20558e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(CoverMainSyncSettingsActivity coverMainSyncSettingsActivity, Continuation continuation) {
        super(2, continuation);
        this.f20558e = coverMainSyncSettingsActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f20558e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n nVar = (n) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar2 = mm.n.f17980a;
        nVar.invokeSuspend(nVar2);
        return nVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        float fraction;
        int i6;
        String value;
        String value2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CoverMainSyncSettingsActivity coverMainSyncSettingsActivity = this.f20558e;
        StateFlow<Boolean> coverMainSync = coverMainSyncSettingsActivity.i().getCoverMainSync();
        boolean z2 = coverMainSync != null && coverMainSync.getValue().booleanValue();
        w8.c0 c0Var = coverMainSyncSettingsActivity.f4778n;
        if (c0Var == null) {
            gi.k.Z("binding");
            throw null;
        }
        Toolbar toolbar = (Toolbar) c0Var.f24824p;
        coverMainSyncSettingsActivity.setTitle(R.string.cover_screen_mirroring);
        coverMainSyncSettingsActivity.setSupportActionBar(toolbar);
        f.b supportActionBar = coverMainSyncSettingsActivity.getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        LinearLayout linearLayout = (LinearLayout) c0Var.f24822n;
        gi.k.l(linearLayout, "coverMainSyncPreview");
        coverMainSyncSettingsActivity.j(linearLayout);
        AppCompatButton appCompatButton = (AppCompatButton) c0Var.f24811c;
        appCompatButton.setEnabled(true);
        appCompatButton.getBackground().setAlpha(102);
        appCompatButton.setWidth(500);
        int rotation = coverMainSyncSettingsActivity.getWindowManager().getDefaultDisplay().getRotation();
        DeviceStatusSource deviceStatusSource = coverMainSyncSettingsActivity.deviceStatusSource;
        if (deviceStatusSource == null) {
            gi.k.Z("deviceStatusSource");
            throw null;
        }
        boolean zIsCoverState = deviceStatusSource.isCoverState(true);
        mm.j jVar = coverMainSyncSettingsActivity.f4779o;
        if (zIsCoverState) {
            fraction = coverMainSyncSettingsActivity.getResources().getFraction(rotation % 2 == 0 ? R.fraction.cover_main_sync_preview_bg_height : R.fraction.cover_main_sync_preview_bg_height_landscape, ((WindowBounds) jVar.getValue()).getHeight(), 1);
        } else if (coverMainSyncSettingsActivity.isInMultiWindowMode()) {
            fraction = coverMainSyncSettingsActivity.getResources().getFraction(rotation % 2 == 0 ? R.fraction.cover_main_sync_preview_bg_height_popover : R.fraction.cover_main_sync_preview_bg_height_popover_landscape, ((WindowBounds) jVar.getValue()).getHeight(), 1);
        } else {
            fraction = coverMainSyncSettingsActivity.getResources().getFraction(rotation % 2 == 0 ? R.fraction.cover_main_sync_preview_bg_height_winner : R.fraction.cover_main_sync_preview_bg_height_winner_landscape, ((WindowBounds) jVar.getValue()).getHeight(), 1);
        }
        w8.c0 c0Var2 = coverMainSyncSettingsActivity.f4778n;
        if (c0Var2 == null) {
            gi.k.Z("binding");
            throw null;
        }
        int i10 = (int) fraction;
        ((LottieAnimationView) c0Var2.f24823o).getLayoutParams().height = i10;
        w8.c0 c0Var3 = coverMainSyncSettingsActivity.f4778n;
        if (c0Var3 == null) {
            gi.k.Z("binding");
            throw null;
        }
        ((LinearLayout) c0Var3.f24822n).getLayoutParams().height = i10;
        Resources resources = coverMainSyncSettingsActivity.getResources();
        DeviceStatusSource deviceStatusSource2 = coverMainSyncSettingsActivity.deviceStatusSource;
        if (deviceStatusSource2 == null) {
            gi.k.Z("deviceStatusSource");
            throw null;
        }
        if (deviceStatusSource2.isCoverState(true)) {
            i6 = R.fraction.cover_main_sync_content_side_padding_front;
        } else {
            i6 = coverMainSyncSettingsActivity.isInMultiWindowMode() ? R.fraction.cover_main_sync_popover_content_side_padding : R.fraction.cover_main_sync_content_side_padding;
        }
        int fraction2 = (int) resources.getFraction(i6, ((WindowBounds) jVar.getValue()).getWidth(), 1);
        ((LinearLayout) c0Var.f24812d).setPadding(fraction2, coverMainSyncSettingsActivity.getResources().getDimensionPixelSize(R.dimen.cover_main_sync_content_top_padding), fraction2, 0);
        TextView textView = (TextView) c0Var.f24813e;
        gi.k.l(textView, "coverMainSyncHelpLastBackup");
        String str = "";
        if (z2) {
            try {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy/MM/dd");
                StateFlow<String> coverMainSyncTime = coverMainSyncSettingsActivity.i().getCoverMainSyncTime();
                if (coverMainSyncTime == null || (value2 = coverMainSyncTime.getValue()) == null) {
                    value2 = "";
                }
                Date date = simpleDateFormat.parse(value2);
                Object[] objArr = new Object[1];
                String str2 = date != null ? DateFormat.getMediumDateFormat(coverMainSyncSettingsActivity).format(date) : null;
                if (str2 == null) {
                    str2 = "";
                }
                objArr[0] = str2;
                textView.setText(coverMainSyncSettingsActivity.getString(R.string.previous_layout_backed_up, objArr));
            } catch (ParseException unused) {
                Object[] objArr2 = new Object[1];
                StateFlow<String> coverMainSyncTime2 = coverMainSyncSettingsActivity.i().getCoverMainSyncTime();
                if (coverMainSyncTime2 != null && (value = coverMainSyncTime2.getValue()) != null) {
                    str = value;
                }
                objArr2[0] = str;
                textView.setText(coverMainSyncSettingsActivity.getString(R.string.previous_layout_backed_up, objArr2));
            }
            textView.setVisibility(0);
        } else {
            textView.setVisibility(4);
        }
        coverMainSyncSettingsActivity.k(z2, true);
        int color = coverMainSyncSettingsActivity.getColor(R.color.cover_sync_setting_selected_button_color);
        if (z2) {
            w8.c0 c0Var4 = coverMainSyncSettingsActivity.f4778n;
            if (c0Var4 == null) {
                gi.k.Z("binding");
                throw null;
            }
            ((TextView) c0Var4.f24821m).setTextColor(color);
            w8.c0 c0Var5 = coverMainSyncSettingsActivity.f4778n;
            if (c0Var5 == null) {
                gi.k.Z("binding");
                throw null;
            }
            TextView textView2 = (TextView) c0Var5.f24821m;
            gi.k.l(textView2, "binding.coverMainSyncOnText");
            CoverMainSyncSettingsActivity.m(textView2);
            w8.c0 c0Var6 = coverMainSyncSettingsActivity.f4778n;
            if (c0Var6 == null) {
                gi.k.Z("binding");
                throw null;
            }
            TextView textView3 = (TextView) c0Var6.f24818j;
            gi.k.l(textView3, "binding.coverMainSyncOffText");
            CoverMainSyncSettingsActivity.l(textView3);
        } else {
            w8.c0 c0Var7 = coverMainSyncSettingsActivity.f4778n;
            if (c0Var7 == null) {
                gi.k.Z("binding");
                throw null;
            }
            ((TextView) c0Var7.f24818j).setTextColor(color);
            w8.c0 c0Var8 = coverMainSyncSettingsActivity.f4778n;
            if (c0Var8 == null) {
                gi.k.Z("binding");
                throw null;
            }
            TextView textView4 = (TextView) c0Var8.f24818j;
            gi.k.l(textView4, "binding.coverMainSyncOffText");
            CoverMainSyncSettingsActivity.m(textView4);
            w8.c0 c0Var9 = coverMainSyncSettingsActivity.f4778n;
            if (c0Var9 == null) {
                gi.k.Z("binding");
                throw null;
            }
            TextView textView5 = (TextView) c0Var9.f24821m;
            gi.k.l(textView5, "binding.coverMainSyncOnText");
            CoverMainSyncSettingsActivity.l(textView5);
        }
        return mm.n.f17980a;
    }
}
