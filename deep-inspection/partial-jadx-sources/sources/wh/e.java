package wh;

import android.view.View;
import android.widget.TextView;
import androidx.appcompat.widget.SwitchCompat;
import com.samsung.android.sdk.commandview.widget.ContrastTextView;
import com.sec.android.app.launcher.R;
import n0.f;
import th.g;
import w0.h;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f25059i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e(View view, int i6) {
        super(7, view);
        this.f25059i = i6;
    }

    @Override // w0.h
    public final void g(rh.a aVar, f fVar) {
        switch (this.f25059i) {
            case 0:
                tm.a.R("ToggleCommandViewHolder", "onBind: " + h.j(aVar));
                View view = (View) this.f24615h;
                SwitchCompat switchCompat = (SwitchCompat) view.findViewById(R.id.action_switch);
                if (switchCompat != null) {
                    switchCompat.setOnCheckedChangeListener(null);
                    switchCompat.setChecked(((g) aVar.f21774h).f23073c);
                    switchCompat.setOnCheckedChangeListener(new androidx.picker.features.composable.widget.c(1 == true ? 1 : 0, fVar, aVar));
                    boolean z2 = aVar.f21775i == 1;
                    switchCompat.setEnabled(z2);
                    switchCompat.setAlpha(z2 ? 1.0f : view.getResources().getFloat(R.dimen.command_disabled_color_alpha));
                } else {
                    tm.a.R("ToggleCommandViewHolder", "onBind: invalid layout");
                }
                break;
            default:
                tm.a.R("IntentCommandViewHolder", "onBind: " + aVar.f21774h.a() + " " + aVar.f21767a);
                m(aVar.f21768b);
                l(aVar.f21769c);
                break;
        }
    }

    @Override // w0.h
    public final void k(String str) {
        switch (this.f25059i) {
            case 0:
                View view = (View) this.f24615h;
                View viewFindViewById = view.findViewById(android.R.id.title);
                if (viewFindViewById instanceof ContrastTextView) {
                    ((ContrastTextView) viewFindViewById).setContrastWord(str);
                }
                TextView textView = (TextView) view.findViewById(android.R.id.summary);
                if (textView instanceof ContrastTextView) {
                    ((ContrastTextView) textView).setContrastWord(str);
                }
                break;
        }
    }

    @Override // w0.h
    public final void l(String str) {
        int i6 = this.f25059i;
        Object obj = this.f24615h;
        switch (i6) {
            case 0:
                TextView textView = (TextView) ((View) obj).findViewById(android.R.id.summary);
                textView.setText(str);
                textView.setVisibility((str == null || str.isEmpty()) ? 8 : 0);
                break;
            default:
                ((TextView) ((View) obj).findViewById(android.R.id.summary)).setText(str);
                break;
        }
    }

    @Override // w0.h
    public final void m(String str) {
        int i6 = this.f25059i;
        Object obj = this.f24615h;
        switch (i6) {
            case 0:
                ((TextView) ((View) obj).findViewById(android.R.id.title)).setText(str);
                break;
            default:
                ((TextView) ((View) obj).findViewById(android.R.id.title)).setText(str);
                break;
        }
    }
}
