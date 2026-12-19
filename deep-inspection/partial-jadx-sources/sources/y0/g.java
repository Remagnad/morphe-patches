package y0;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.view.animation.PathInterpolator;
import android.widget.ImageButton;
import android.widget.TextView;
import androidx.appcompat.widget.t4;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.lifecycle.ViewModelKt;
import androidx.picker.widget.SeslDatePicker;
import androidx.preference.PreferenceFragment;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.PreferenceScreen;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.SeslImmersiveScrollBehavior;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.app.honeyspace.edge.CocktailBarService;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgeScreenSettingsMain;
import com.samsung.app.honeyspace.edge.cocktailsettings.HandleSettings;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import com.sec.android.app.launcher.R;
import java.util.Calendar;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class g extends Handler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25852a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25853b;

    public /* synthetic */ g(int i6, Object obj) {
        this.f25852a = i6;
        this.f25853b = obj;
    }

    @Override // android.os.Handler
    public final void dispatchMessage(Message message) {
        int i6 = this.f25852a;
        Object obj = this.f25853b;
        switch (i6) {
            case 7:
                if (message.what == 0) {
                    HandleSettings handleSettings = (HandleSettings) obj;
                    Activity activity = (Activity) message.obj;
                    int i10 = HandleSettings.F;
                    handleSettings.getClass();
                    Intent intent = new Intent(activity, (Class<?>) HandleSettings.class);
                    intent.putExtra("FromPanel", handleSettings.f7902y);
                    intent.putExtra(ComponentConstants.SETTINGS_FRAGMENT_ARGS_KEY, handleSettings.B);
                    intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    intent.addFlags(268435456);
                    activity.startActivity(intent);
                }
                break;
            case 8:
                gi.k.m(message, "msg");
                if (message.what == 0) {
                    FromRecentViewModel fromRecentViewModel = (FromRecentViewModel) obj;
                    lk.t tVar = (lk.t) fromRecentViewModel.f8022h;
                    tVar.getClass();
                    Flow flowM227catch = FlowKt.m227catch(FlowKt.flow(new lk.k(tVar, null)), new lk.l(null));
                    gi.k.k(flowM227catch, "null cannot be cast to non-null type kotlinx.coroutines.flow.Flow<com.honeyspace.ui.common.Outcome<kotlin.Pair<com.honeyspace.sdk.source.entity.ComponentKey, kotlin.Int>>>");
                    FlowKt.launchIn(FlowKt.onEach(flowM227catch, new sk.f(fromRecentViewModel, null)), ViewModelKt.getViewModelScope(fromRecentViewModel));
                }
                break;
            default:
                super.dispatchMessage(message);
                break;
        }
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        int i6 = this.f25852a;
        Object obj = this.f25853b;
        switch (i6) {
            case 0:
                int i10 = message.what;
                if (i10 == 1) {
                    android.support.v4.media.e.w(obj);
                    throw null;
                }
                if (i10 == 2) {
                    android.support.v4.media.e.w(obj);
                    throw null;
                }
                if (i10 == 3) {
                    android.support.v4.media.e.w(obj);
                    throw null;
                }
                throw new RuntimeException("Unknown message " + message);
            case 1:
                super.handleMessage(message);
                int i11 = message.what;
                if (i11 == 1000) {
                    SeslDatePicker seslDatePicker = (SeslDatePicker) obj;
                    if (seslDatePicker.f2455t.get(1) <= seslDatePicker.getMaxYear()) {
                        Calendar calendar = seslDatePicker.f2455t;
                        if (calendar.get(1) < seslDatePicker.getMinYear()) {
                            return;
                        }
                        String strB = SeslDatePicker.b(seslDatePicker, calendar);
                        TextView textView = seslDatePicker.W;
                        textView.setText(strB);
                        if (!SeslDatePicker.b(seslDatePicker, calendar).equals(SeslDatePicker.b(seslDatePicker, seslDatePicker.f2449q))) {
                            seslDatePicker.U.announceForAccessibility(textView.getText());
                        }
                        textView.setContentDescription(strB + ", " + seslDatePicker.f2431h.getString(seslDatePicker.f2462x == 0 ? R.string.sesl_date_picker_switch_to_month_day_year_view_description : R.string.sesl_date_picker_switch_to_calendar_description));
                        return;
                    }
                    return;
                }
                if (i11 != 1001) {
                    return;
                }
                SeslDatePicker seslDatePicker2 = (SeslDatePicker) obj;
                if (seslDatePicker2.f2462x == 1) {
                    SeslDatePicker.d(seslDatePicker2, 0.0f, false);
                    SeslDatePicker.a(seslDatePicker2, 0.0f, false);
                    seslDatePicker2.W.sendAccessibilityEvent(8);
                    return;
                }
                int iK = k9.a.K();
                ImageButton imageButton = seslDatePicker2.f2436j0;
                ImageButton imageButton2 = seslDatePicker2.f2434i0;
                if (iK != -1) {
                    zn.a.X(iK, imageButton2);
                    zn.a.X(iK, imageButton);
                }
                t4.a(imageButton2, seslDatePicker2.getResources().getString(R.string.sesl_date_picker_decrement_month));
                t4.a(imageButton, seslDatePicker2.getResources().getString(R.string.sesl_date_picker_increment_month));
                int i12 = seslDatePicker2.O;
                if (i12 > 0 && i12 < seslDatePicker2.P - 1) {
                    SeslDatePicker.d(seslDatePicker2, 1.0f, true);
                    SeslDatePicker.a(seslDatePicker2, 1.0f, true);
                    return;
                }
                int i13 = seslDatePicker2.P;
                if (i13 == 1) {
                    SeslDatePicker.d(seslDatePicker2, 0.4f, false);
                    SeslDatePicker.a(seslDatePicker2, 0.4f, false);
                    seslDatePicker2.l();
                    return;
                } else if (i12 == 0) {
                    SeslDatePicker.d(seslDatePicker2, 0.4f, false);
                    SeslDatePicker.a(seslDatePicker2, 1.0f, true);
                    seslDatePicker2.l();
                    return;
                } else {
                    if (i12 == i13 - 1) {
                        SeslDatePicker.d(seslDatePicker2, 1.0f, true);
                        SeslDatePicker.a(seslDatePicker2, 0.4f, false);
                        seslDatePicker2.l();
                        return;
                    }
                    return;
                }
            case 2:
                if (message.what != 1) {
                    return;
                }
                PreferenceFragment preferenceFragment = (PreferenceFragment) obj;
                PreferenceScreen preferenceScreen = preferenceFragment.f3008h.f21922g;
                if (preferenceScreen != null) {
                    preferenceFragment.f3009i.setAdapter(new androidx.preference.b(preferenceScreen));
                    preferenceScreen.s();
                    return;
                }
                return;
            case 3:
                if (message.what != 1) {
                    return;
                }
                PreferenceFragmentCompat preferenceFragmentCompat = (PreferenceFragmentCompat) obj;
                PreferenceScreen preferenceScreen2 = preferenceFragmentCompat.f3024h.f21922g;
                if (preferenceScreen2 != null) {
                    preferenceFragmentCompat.f3025i.setAdapter(new androidx.preference.b(preferenceScreen2));
                    preferenceScreen2.s();
                    return;
                }
                return;
            case 4:
                if (message.what == 100) {
                    SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = (SeslImmersiveScrollBehavior) obj;
                    if (seslImmersiveScrollBehavior.R()) {
                        int i14 = -seslImmersiveScrollBehavior.D.getUpNestedPreScrollRange();
                        CoordinatorLayout coordinatorLayout = seslImmersiveScrollBehavior.E;
                        AppBarLayout appBarLayout = seslImmersiveScrollBehavior.D;
                        seslImmersiveScrollBehavior.f4993b0 = i14;
                        PathInterpolator pathInterpolator = new PathInterpolator(0.17f, 0.17f, 0.2f, 1.0f);
                        float fG = (-seslImmersiveScrollBehavior.D.getHeight()) + seslImmersiveScrollBehavior.D.g();
                        int[] iArr = {0};
                        ValueAnimator valueAnimator = seslImmersiveScrollBehavior.f4994c0;
                        if (valueAnimator == null) {
                            ValueAnimator valueAnimator2 = new ValueAnimator();
                            seslImmersiveScrollBehavior.f4994c0 = valueAnimator2;
                            valueAnimator2.addUpdateListener(new f6.l(seslImmersiveScrollBehavior, iArr, coordinatorLayout, appBarLayout));
                        } else {
                            valueAnimator.cancel();
                        }
                        seslImmersiveScrollBehavior.f4994c0.addListener(new androidx.appcompat.widget.e(4, seslImmersiveScrollBehavior));
                        seslImmersiveScrollBehavior.f4994c0.setDuration(150L);
                        seslImmersiveScrollBehavior.f4994c0.setInterpolator(pathInterpolator);
                        seslImmersiveScrollBehavior.f4994c0.setStartDelay(0L);
                        ValueAnimator valueAnimator3 = seslImmersiveScrollBehavior.f4994c0;
                        int[] iArr2 = new int[2];
                        iArr2[0] = seslImmersiveScrollBehavior.Z ? -seslImmersiveScrollBehavior.D.getHeight() : (int) fG;
                        iArr2[1] = (int) fG;
                        valueAnimator3.setIntValues(iArr2);
                        seslImmersiveScrollBehavior.f4994c0.start();
                        return;
                    }
                    return;
                }
                return;
            case 5:
                super.handleMessage(message);
                tm.a.R("CommandView", "handleMessage: " + message.what);
                int i15 = message.what;
                if (i15 != 0) {
                    if (i15 != 1) {
                        return;
                    }
                    ((Runnable) message.obj).run();
                    return;
                } else {
                    ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
                    executorServiceNewSingleThreadExecutor.execute((Runnable) message.obj);
                    executorServiceNewSingleThreadExecutor.shutdown();
                    return;
                }
            case 6:
                if (message.what == 1) {
                    EdgeScreenSettingsMain edgeScreenSettingsMain = (EdgeScreenSettingsMain) obj;
                    boolean zBooleanValue = ((Boolean) message.obj).booleanValue();
                    int i16 = EdgeScreenSettingsMain.f7864n;
                    edgeScreenSettingsMain.getClass();
                    oc.a.r().getClass();
                    oc.a.C(edgeScreenSettingsMain, "Edge.EdgeScreenSettingsMain", "startService : launchCocktailFromPanel " + zBooleanValue);
                    if (!zBooleanValue) {
                        zn.a.a0(edgeScreenSettingsMain.getBaseContext(), 0);
                        return;
                    } else {
                        edgeScreenSettingsMain.startService(new Intent(edgeScreenSettingsMain, (Class<?>) CocktailBarService.class));
                        zn.a.a0(edgeScreenSettingsMain.getBaseContext(), 1);
                        return;
                    }
                }
                return;
            default:
                super.handleMessage(message);
                return;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(Object obj, Looper looper, int i6) {
        super(looper);
        this.f25852a = i6;
        this.f25853b = obj;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(FromRecentViewModel fromRecentViewModel, Looper looper) {
        super(looper);
        this.f25852a = 8;
        this.f25853b = fromRecentViewModel;
    }
}
