package wh;

import android.content.Context;
import android.os.Looper;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.sec.android.app.launcher.R;
import ie.c0;
import n0.f;
import w0.h;
import y0.g;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends FrameLayout {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final /* synthetic */ int f25042o = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public h f25043e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public rh.a f25044h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f25045i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public a f25046j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f25047k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f25048l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final g f25049m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final f f25050n;

    public b(Context context) {
        super(context);
        this.f25047k = 0L;
        this.f25048l = 1000L;
        this.f25049m = new g(this, Looper.getMainLooper(), 5);
        this.f25050n = new f(11, this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setCommandImpl(rh.a aVar) {
        h eVar;
        th.b bVar;
        rh.a aVar2;
        tm.a.R("CommandView", "setCommandImpl: " + aVar);
        if (this.f25043e == null || (aVar2 = this.f25044h) == null || aVar2.f21774h.a() != aVar.f21774h.a()) {
            removeAllViewsInLayout();
            Context context = getContext();
            if (aVar == null || (bVar = aVar.f21774h) == null) {
                Log.e("[CmdV-1.1.8]CommandViewHolderFactory", "createCommandViewHolder: invalid command " + aVar);
                eVar = null;
            } else {
                int iA = bVar.a();
                int i6 = 0;
                if (iA != 2) {
                    eVar = iA != 5 ? new e(LayoutInflater.from(context).inflate(R.layout.search_intent_item, (ViewGroup) new FrameLayout(context), false), 1) : new c(LayoutInflater.from(context).inflate(R.layout.sec_search_inline_radio_item, (ViewGroup) new FrameLayout(context), false));
                } else {
                    eVar = new e(LayoutInflater.from(context).inflate(R.layout.sec_search_inline_switch_item, (ViewGroup) new FrameLayout(context), false), i6);
                }
            }
            this.f25043e = eVar;
            if (eVar == null) {
                return;
            }
            View view = (View) eVar.f24615h;
            if (view != null) {
                if (view.getParent() == null) {
                    addView((View) this.f25043e.f24615h);
                } else if (this != view.getParent()) {
                    ((ViewGroup) view.getParent()).removeView(view);
                    addView((View) this.f25043e.f24615h);
                }
            }
        }
        this.f25043e.g(aVar, this.f25050n);
        this.f25043e.k(this.f25045i);
        this.f25044h = aVar;
    }

    public rh.a getCommand() {
        return this.f25044h;
    }

    public void setCommand(rh.a aVar) {
        tm.a.R("CommandView", "setCommand: " + aVar);
        long jCurrentTimeMillis = System.currentTimeMillis() - this.f25047k;
        g gVar = this.f25049m;
        int i6 = 1;
        gVar.removeMessages(1);
        long j10 = this.f25048l;
        if (jCurrentTimeMillis > j10) {
            setCommandImpl(aVar);
        } else {
            this.f25047k = System.currentTimeMillis();
            gVar.sendMessageDelayed(gVar.obtainMessage(1, new c0(i6, this, aVar)), j10);
        }
    }

    public void setCommandViewListener(a aVar) {
        this.f25046j = aVar;
    }

    public void setHighlightKeyword(String str) {
        this.f25045i = str;
        h hVar = this.f25043e;
        if (hVar != null) {
            hVar.k(str);
        }
    }

    public void setSubText(String str) {
        h hVar = this.f25043e;
        if (hVar != null) {
            hVar.l(str);
        }
    }

    public void setTitleText(String str) {
        h hVar = this.f25043e;
        if (hVar != null) {
            hVar.m(str);
        }
    }
}
