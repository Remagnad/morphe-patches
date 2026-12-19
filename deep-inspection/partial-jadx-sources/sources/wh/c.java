package wh;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.picker.widget.g;
import com.samsung.android.sdk.commandview.widget.ContrastTextView;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import n0.f;
import w0.h;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f25051i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f25052j;

    public c(View view) {
        super(7, view);
        this.f25051i = new ArrayList();
    }

    @Override // w0.h
    public final void g(rh.a aVar, f fVar) {
        tm.a.R("SingleChoiceCommandViewHolder", "onBind: " + aVar + h.j(aVar));
        this.f25052j = ((th.e) aVar.f21774h).f23067c;
        ViewGroup viewGroup = (ViewGroup) ((View) this.f24615h).findViewById(R.id.entry_layout);
        if (TextUtils.isEmpty(aVar.f21770d)) {
            String str = aVar.f21767a;
            if (!TextUtils.isEmpty(str)) {
                String authority = Uri.parse(str).getAuthority();
                if (!TextUtils.isEmpty(authority)) {
                    aVar.f21770d = authority.replace(".command", "");
                }
            }
        }
        String str2 = aVar.f21770d;
        ArrayList arrayList = ((th.e) aVar.f21774h).f23072h;
        String str3 = this.f25052j;
        boolean z2 = aVar.f21775i == 1;
        g gVar = new g(8, fVar, aVar);
        if (arrayList == null || arrayList.isEmpty()) {
            viewGroup.setVisibility(8);
            return;
        }
        int iMin = Math.min(3, arrayList.size());
        synchronized (this.f25051i) {
            this.f25051i.clear();
            for (int i6 = 0; i6 < iMin; i6++) {
                Context context = viewGroup.getContext();
                g gVar2 = new g(9, this, gVar);
                View viewInflate = LayoutInflater.from(context).inflate(R.layout.sec_search_inline_radio_entry_large_image, viewGroup, false);
                d dVar = new d(viewInflate, gVar2);
                this.f25051i.add(dVar);
                dVar.a(str2, (th.d) arrayList.get(i6), str3);
                viewInflate.setEnabled(z2);
                viewInflate.setAlpha(z2 ? 1.0f : ((View) this.f24615h).getResources().getFloat(R.dimen.command_disabled_color_alpha));
            }
        }
        viewGroup.removeAllViews();
        synchronized (this.f25051i) {
            this.f25051i.stream().forEach(new com.android.systemui.shared.condition.d(7, viewGroup));
        }
    }

    @Override // w0.h
    public final void k(String str) {
        View view = (View) this.f24615h;
        View viewFindViewById = view.findViewById(android.R.id.title);
        if (viewFindViewById instanceof ContrastTextView) {
            ((ContrastTextView) viewFindViewById).setContrastWord(str);
        }
        TextView textView = (TextView) view.findViewById(android.R.id.summary);
        if (textView instanceof ContrastTextView) {
            ((ContrastTextView) textView).setContrastWord(str);
        }
    }

    @Override // w0.h
    public final void l(String str) {
        TextView textView = (TextView) ((View) this.f24615h).findViewById(android.R.id.summary);
        textView.setText(str);
        textView.setVisibility((str == null || str.isEmpty()) ? 8 : 0);
    }

    @Override // w0.h
    public final void m(String str) {
        ((TextView) ((View) this.f24615h).findViewById(android.R.id.title)).setText(str);
    }
}
