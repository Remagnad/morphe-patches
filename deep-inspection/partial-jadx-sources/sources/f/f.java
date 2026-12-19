package f;

import android.R;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.res.TypedArray;
import android.os.Message;
import android.util.Log;
import android.view.View;
import androidx.appcompat.widget.SeslSwitchBar;
import androidx.appcompat.widget.SeslToggleSwitch;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.o4;
import androidx.lifecycle.ViewModelKt;
import androidx.preference.Preference;
import androidx.preference.SwitchPreference;
import androidx.preference.SwitchPreferenceCompat;
import com.google.android.material.datepicker.MaterialCalendar;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.RelativeLinkPreference;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class f implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9960e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f9961h;

    public f() {
        this.f9960e = 8;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        Message message;
        Message message2;
        Message message3;
        Message messageObtain = null;
        messageObtain = null;
        switch (this.f9960e) {
            case 0:
                n nVar = (n) this.f9961h;
                if (view == nVar.f10064k && (message3 = nVar.f10066m) != null) {
                    messageObtain = Message.obtain(message3);
                } else if (view == nVar.f10068o && (message2 = nVar.f10070q) != null) {
                    messageObtain = Message.obtain(message2);
                } else if (view == nVar.f10072s && (message = nVar.f10074u) != null) {
                    messageObtain = Message.obtain(message);
                }
                if (messageObtain != null) {
                    messageObtain.sendToTarget();
                }
                n nVar2 = (n) this.f9961h;
                nVar2.N.obtainMessage(1, nVar2.f10055b).sendToTarget();
                break;
            case 1:
                SeslToggleSwitch seslToggleSwitch = ((SeslSwitchBar) this.f9961h).f878h;
                if (seslToggleSwitch != null && seslToggleSwitch.isEnabled()) {
                    SeslToggleSwitch seslToggleSwitch2 = ((SeslSwitchBar) this.f9961h).f878h;
                    seslToggleSwitch2.setChecked(!seslToggleSwitch2.isChecked());
                    break;
                }
                break;
            case 2:
                o4 o4Var = ((Toolbar) this.f9961h).S;
                k.n nVar3 = o4Var != null ? o4Var.f1205h : null;
                if (nVar3 != null) {
                    nVar3.collapseActionView();
                }
                break;
            case 3:
                ((Preference) this.f9961h).C(view);
                break;
            case 4:
                ((SwitchPreference) this.f9961h).b();
                break;
            case 5:
                ((SwitchPreferenceCompat) this.f9961h).b();
                break;
            case 6:
                j6.g gVar = (j6.g) this.f9961h;
                if (gVar.f14878o && gVar.isShowing()) {
                    j6.g gVar2 = (j6.g) this.f9961h;
                    if (!gVar2.f14880q) {
                        TypedArray typedArrayObtainStyledAttributes = gVar2.getContext().obtainStyledAttributes(new int[]{R.attr.windowCloseOnTouchOutside});
                        gVar2.f14879p = typedArrayObtainStyledAttributes.getBoolean(0, true);
                        typedArrayObtainStyledAttributes.recycle();
                        gVar2.f14880q = true;
                    }
                    if (gVar2.f14879p) {
                        ((j6.g) this.f9961h).cancel();
                    }
                    break;
                }
                break;
            case 7:
                MaterialCalendar materialCalendar = (MaterialCalendar) this.f9961h;
                int i6 = materialCalendar.f5124k;
                if (i6 == 2) {
                    materialCalendar.l(1);
                } else if (i6 == 1) {
                    materialCalendar.l(2);
                }
                break;
            case 8:
                WidgetListViewModel widgetListViewModel = (WidgetListViewModel) this.f9961h;
                widgetListViewModel.getClass();
                gi.k.m(view, "view");
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(widgetListViewModel), null, null, new hf.m(widgetListViewModel, null), 3, null);
                break;
            case 9:
                try {
                    Context context = ((RelativeLinkPreference) this.f9961h).f2972e;
                    Intent intent = new Intent();
                    intent.setClassName("com.android.settings", "com.android.settings.Settings$NotificationPopupStyleSettingsActivity");
                    intent.addFlags(268468224);
                    context.startActivity(intent);
                } catch (ActivityNotFoundException e3) {
                    Log.d("Edge.RelativeLinkPreference", "Activity Not Found");
                    e3.printStackTrace();
                    return;
                }
                break;
            default:
                ((Runnable) this.f9961h).run();
                break;
        }
    }

    public /* synthetic */ f(int i6, Object obj) {
        this.f9960e = i6;
        this.f9961h = obj;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(SwitchPreference switchPreference) {
        this(4, switchPreference);
        this.f9960e = 4;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(SwitchPreferenceCompat switchPreferenceCompat) {
        this(5, switchPreferenceCompat);
        this.f9960e = 5;
    }
}
