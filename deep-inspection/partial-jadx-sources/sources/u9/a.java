package u9;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.AppLabelTextView;
import com.sec.android.app.launcher.R;
import d9.a0;
import d9.b1;
import d9.c0;
import d9.d1;
import d9.e0;
import d9.g0;
import d9.n0;
import d9.p1;
import d9.t0;
import d9.v0;
import d9.y;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import s9.h0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends h {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f23704l = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f23705j = 5;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ViewDataBinding f23706k;

    public a(y yVar) {
        super(yVar);
        this.f23706k = yVar;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        switch (this.f23705j) {
            case 0:
                return "AppsCardItemLandViewHolder";
            case 1:
                return "AppsCardItemViewHolder";
            case 2:
                return "ChipCardItemViewHolder";
            case 3:
                return "ContactCardItemViewHolder";
            case 4:
                return "DirectoryCardItemViewHolder";
            case 5:
                return "EmailCardItemViewHolder";
            case 6:
                return "GalleryCardItemViewHolder";
            case 7:
                return "GridMovieCardItemViewHolder";
            case 8:
                return "HotwordsItemViewHolder";
            case 9:
                return "ListLargeCardItemViewHolder";
            case 10:
                return "PredictMovieCardItemViewHolder";
            case 11:
                return "PredictMusicCardItemViewHolder";
            case 12:
                return "StoreCardItemViewHolder";
            case 13:
                return "SubHeaderCardItemViewHolder";
            default:
                return "YoutubeCardItemViewHolder";
        }
    }

    @Override // u9.h
    public final ViewDataBinding q() {
        int i6 = this.f23705j;
        ViewDataBinding viewDataBinding = this.f23706k;
        switch (i6) {
            case 0:
                return (d9.c) viewDataBinding;
            case 1:
                return (d9.e) viewDataBinding;
            case 2:
                return (d9.s) viewDataBinding;
            case 3:
                return (d9.u) viewDataBinding;
            case 4:
                return (y) viewDataBinding;
            case 5:
                return (a0) viewDataBinding;
            case 6:
                return (c0) viewDataBinding;
            case 7:
                return (e0) viewDataBinding;
            case 8:
                return (g0) viewDataBinding;
            case 9:
                return (n0) viewDataBinding;
            case 10:
                return (t0) viewDataBinding;
            case 11:
                return (v0) viewDataBinding;
            case 12:
                return (b1) viewDataBinding;
            case 13:
                return (d1) viewDataBinding;
            default:
                return (p1) viewDataBinding;
        }
    }

    @Override // u9.h
    public final ImageView r() {
        int i6 = this.f23705j;
        ViewDataBinding viewDataBinding = this.f23706k;
        switch (i6) {
            case 0:
                return ((d9.c) viewDataBinding).f8416e;
            case 1:
                return ((d9.e) viewDataBinding).f8437e;
            case 2:
                return null;
            case 3:
                return ((d9.u) viewDataBinding).f8582h;
            case 4:
                return ((y) viewDataBinding).f8609e;
            case 5:
                return null;
            case 6:
                return ((c0) viewDataBinding).f8421e;
            case 7:
                return ((e0) viewDataBinding).f8442e;
            case 8:
                return null;
            case 9:
                return ((n0) viewDataBinding).f8527e;
            case 10:
                return ((t0) viewDataBinding).f8579e;
            case 11:
                return ((v0) viewDataBinding).f8594e;
            case 12:
                return ((b1) viewDataBinding).f8407h;
            case 13:
                return null;
            default:
                return ((p1) viewDataBinding).f8552i;
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0045  */
    @Override // u9.h
    public final void t(c cVar, CoroutineScope coroutineScope) {
        boolean z2;
        int i6 = this.f23705j;
        int i10 = 1;
        ViewDataBinding viewDataBinding = this.f23706k;
        switch (i6) {
            case 0:
                gi.k.m(cVar, "cardItem");
                ((d9.c) viewDataBinding).getRoot().setOnLongClickListener(new t9.i(i10, this, cVar));
                super.t(cVar, coroutineScope);
                break;
            case 1:
                gi.k.m(cVar, "cardItem");
                ((d9.e) viewDataBinding).getRoot().setOnLongClickListener(new t9.i(2, this, cVar));
                super.t(cVar, coroutineScope);
                break;
            case 2:
                gi.k.m(cVar, "cardItem");
                d9.s sVar = (d9.s) viewDataBinding;
                sVar.d(cVar);
                if (cVar.w != null) {
                    z2 = false;
                } else {
                    String str = cVar.f23710d;
                    if (str != null ? dn.n.F0(str, "#") : false) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                sVar.c(Boolean.valueOf(z2));
                sVar.getRoot().setOnClickListener(new v1.d(8, this, cVar));
                i iVar = new i(cVar, 0);
                ImageView imageView = sVar.f8570e;
                imageView.setOnClickListener(iVar);
                imageView.setContentDescription(sVar.getRoot().getContext().getString(R.string.search_card_recent_searches_delete_btn_tts, cVar.f23710d));
                String str2 = cVar.f23716j;
                if (str2 != null) {
                    w(str2);
                }
                sVar.executePendingBindings();
                break;
            case 8:
                gi.k.m(cVar, "cardItem");
                g0 g0Var = (g0) viewDataBinding;
                g0Var.c(cVar);
                g0Var.getRoot().setOnClickListener(new v1.d(9, this, cVar));
                g0Var.executePendingBindings();
                break;
            default:
                super.t(cVar, coroutineScope);
                break;
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0093  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // u9.h
    public final void u(c cVar, CoroutineScope coroutineScope) {
        Drawable drawable;
        Uri uri;
        Flow flowOnEach;
        Flow flowFlowOn;
        int i6 = this.f23705j;
        ViewDataBinding viewDataBinding = this.f23706k;
        switch (i6) {
            case 3:
                gi.k.m(cVar, "cardItem");
                int size = cVar.f23730y.size();
                int i10 = 0;
                while (i10 < size) {
                    ImageView imageView = i10 == 0 ? ((d9.u) viewDataBinding).f8581e : ((d9.u) viewDataBinding).f8583i;
                    s sVar = (s) cVar.f23730y.get(i10);
                    if (imageView != null) {
                        Uri uri2 = sVar.f23773a;
                        h0 h0Var = cVar.f23726t;
                        if (uri2 == null || h0Var == null) {
                            drawable = null;
                        } else {
                            Context context = imageView.getContext();
                            gi.k.l(context, "context");
                            MutableStateFlow mutableStateFlowA = h0Var.a(context, uri2);
                            if (mutableStateFlowA != null) {
                                drawable = (Drawable) mutableStateFlowA.getValue();
                            } else {
                                drawable = null;
                            }
                        }
                        imageView.setImageDrawable(drawable);
                        if (drawable == null && (uri = sVar.f23773a) != null && h0Var != null) {
                            Context context2 = imageView.getContext();
                            gi.k.l(context2, "context");
                            MutableStateFlow mutableStateFlowA2 = h0Var.a(context2, uri);
                            if (mutableStateFlowA2 != null && (flowOnEach = FlowKt.onEach(mutableStateFlowA2, new k(imageView, null))) != null && (flowFlowOn = FlowKt.flowOn(flowOnEach, Dispatchers.getDefault())) != null) {
                                FlowKt.launchIn(flowFlowOn, coroutineScope);
                            }
                        }
                        imageView.setOnClickListener(new e2.a(11, sVar));
                        imageView.setContentDescription(sVar.f23774b);
                    }
                    i10++;
                }
                break;
            case 12:
                gi.k.m(cVar, "cardItem");
                b1 b1Var = (b1) viewDataBinding;
                b1Var.f8413n.setOnClickListener(new v1.d(10, this, cVar));
                CharSequence text = this.itemView.getContext().getResources().getText(cVar.f23724r ? R.string.search_action_button_description_open : R.string.search_action_button_description_install);
                b1Var.f8406e.setContentDescription(cVar.f23710d + " " + ((Object) text));
                break;
            default:
                gi.k.m(cVar, "cardItem");
                break;
        }
    }

    @Override // u9.h
    public final void v(c cVar) {
        int i6 = this.f23705j;
        ViewDataBinding viewDataBinding = this.f23706k;
        switch (i6) {
            case 0:
                gi.k.m(cVar, "cardItem");
                ((d9.c) viewDataBinding).c(cVar);
                break;
            case 1:
                gi.k.m(cVar, "cardItem");
                ((d9.e) viewDataBinding).c(cVar);
                break;
            case 2:
                gi.k.m(cVar, "cardItem");
                break;
            case 3:
                gi.k.m(cVar, "cardItem");
                ((d9.u) viewDataBinding).c(cVar);
                break;
            case 4:
                gi.k.m(cVar, "cardItem");
                ((y) viewDataBinding).c(cVar);
                break;
            case 5:
                gi.k.m(cVar, "cardItem");
                ((a0) viewDataBinding).c(cVar);
                break;
            case 6:
                gi.k.m(cVar, "cardItem");
                ((c0) viewDataBinding).c(cVar);
                break;
            case 7:
                gi.k.m(cVar, "cardItem");
                ((e0) viewDataBinding).getClass();
                break;
            case 8:
                gi.k.m(cVar, "cardItem");
                ((g0) viewDataBinding).c(cVar);
                break;
            case 9:
                gi.k.m(cVar, "cardItem");
                ((n0) viewDataBinding).c(cVar);
                break;
            case 10:
                gi.k.m(cVar, "cardItem");
                ((t0) viewDataBinding).getClass();
                break;
            case 11:
                gi.k.m(cVar, "cardItem");
                ((v0) viewDataBinding).c(cVar);
                break;
            case 12:
                gi.k.m(cVar, "cardItem");
                ((b1) viewDataBinding).c(cVar);
                break;
            case 13:
                gi.k.m(cVar, "cardItem");
                ((d1) viewDataBinding).c(cVar);
                break;
            default:
                gi.k.m(cVar, "cardItem");
                ((p1) viewDataBinding).c(cVar);
                break;
        }
    }

    @Override // u9.h
    public final void w(String str) {
        int i6 = this.f23705j;
        ViewDataBinding viewDataBinding = this.f23706k;
        switch (i6) {
            case 0:
                ((d9.c) viewDataBinding).f8417h.setContrastWord(str);
                break;
            case 1:
                ((d9.e) viewDataBinding).f8438h.setContrastWord(str);
                break;
            case 2:
                ((d9.s) viewDataBinding).f8573j.setContrastWord(str);
                break;
            case 3:
                d9.u uVar = (d9.u) viewDataBinding;
                uVar.f8584j.setContrastWord(str);
                uVar.f8585k.setContrastWord(str);
                break;
            case 4:
                break;
            case 5:
                a0 a0Var = (a0) viewDataBinding;
                a0Var.f8394e.setContrastWord(str);
                a0Var.f8396i.setContrastWord(str);
                a0Var.f8397j.setContrastWord(str);
                break;
            case 6:
            case 7:
            case 8:
                break;
            case 9:
                n0 n0Var = (n0) viewDataBinding;
                n0Var.f8529i.setContrastWord(str);
                n0Var.f8530j.setContrastWord(str);
                break;
            case 10:
            case 11:
                break;
            case 12:
                b1 b1Var = (b1) viewDataBinding;
                b1Var.f8408i.setContrastWord(str);
                b1Var.f8412m.setContrastWord(str);
                break;
            case 13:
                break;
            default:
                p1 p1Var = (p1) viewDataBinding;
                p1Var.f8553j.setContrastWord(str);
                p1Var.f8551h.setContrastWord(str);
                break;
        }
    }

    @Override // u9.h
    public final void x(s9.b bVar) {
        int i6 = this.f23705j;
        ViewDataBinding viewDataBinding = this.f23706k;
        switch (i6) {
            case 0:
                d9.c cVar = (d9.c) viewDataBinding;
                LinearLayout linearLayout = cVar.f8418i;
                gi.k.l(linearLayout, "binding.tray");
                bVar.c(linearLayout);
                ImageView imageView = cVar.f8416e;
                gi.k.l(imageView, "binding.icon");
                bVar.a(imageView);
                Context context = this.itemView.getContext();
                gi.k.l(context, "itemView.context");
                AppLabelTextView appLabelTextView = cVar.f8417h;
                gi.k.l(appLabelTextView, "binding.label");
                bVar.b(context, appLabelTextView);
                break;
            case 1:
                d9.e eVar = (d9.e) viewDataBinding;
                LinearLayout linearLayout2 = eVar.f8439i;
                gi.k.l(linearLayout2, "binding.tray");
                bVar.c(linearLayout2);
                ImageView imageView2 = eVar.f8437e;
                gi.k.l(imageView2, "binding.icon");
                bVar.a(imageView2);
                Context context2 = this.itemView.getContext();
                gi.k.l(context2, "itemView.context");
                AppLabelTextView appLabelTextView2 = eVar.f8438h;
                gi.k.l(appLabelTextView2, "binding.label");
                bVar.b(context2, appLabelTextView2);
                break;
        }
    }

    public a(a0 a0Var) {
        super(a0Var);
        this.f23706k = a0Var;
    }

    public a(c0 c0Var) {
        super(c0Var);
        this.f23706k = c0Var;
    }

    public a(e0 e0Var) {
        super(e0Var);
        this.f23706k = e0Var;
    }

    public a(n0 n0Var) {
        super(n0Var);
        this.f23706k = n0Var;
    }

    public a(t0 t0Var) {
        super(t0Var);
        this.f23706k = t0Var;
    }

    public a(d1 d1Var) {
        super(d1Var);
        this.f23706k = d1Var;
    }

    public a(v0 v0Var) {
        super(v0Var);
        this.f23706k = v0Var;
    }

    public a(p1 p1Var) {
        super(p1Var);
        this.f23706k = p1Var;
    }

    public a(g0 g0Var) {
        super(g0Var);
        this.f23706k = g0Var;
    }

    public a(d9.c cVar) {
        super(cVar);
        this.f23706k = cVar;
    }

    public a(d9.e eVar) {
        super(eVar);
        this.f23706k = eVar;
    }

    public a(d9.s sVar) {
        super(sVar);
        this.f23706k = sVar;
    }

    public a(b1 b1Var) {
        super(b1Var);
        this.f23706k = b1Var;
    }

    public a(d9.u uVar) {
        super(uVar);
        this.f23706k = uVar;
    }
}
