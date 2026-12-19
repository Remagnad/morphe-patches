package v9;

import android.content.Context;
import android.widget.TextView;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.FontScaleMapper;
import com.sec.android.app.launcher.R;
import d9.l1;
import gi.k;
import u9.i;

/* JADX INFO: loaded from: classes.dex */
public final class d extends t2 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f24380i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l1 f24381e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f24382h;

    public d(l1 l1Var, Context context) {
        super(l1Var.getRoot());
        this.f24381e = l1Var;
        this.f24382h = context;
    }

    public final void q(u9.c cVar) {
        k.m(cVar, ParserConstants.TAG_ITEM);
        l1 l1Var = this.f24381e;
        l1Var.c(cVar);
        l1Var.f8511j.setText(cVar.a());
        String strB = cVar.b();
        TextView textView = l1Var.f8510i;
        textView.setText(strB);
        String strC = cVar.c();
        TextView textView2 = l1Var.f8509h;
        textView2.setText(strC);
        Context context = this.itemView.getContext();
        k.l(context, "itemView.context");
        textView.semSetButtonShapeEnabled(k9.c.d0(context));
        Context context2 = this.itemView.getContext();
        k.l(context2, "itemView.context");
        textView2.semSetButtonShapeEnabled(k9.c.d0(context2));
        textView.getContext().getResources().getDimensionPixelSize(R.dimen.permission_card_button_text_size);
        FontScaleMapper fontScaleMapper = FontScaleMapper.INSTANCE;
        Context context3 = this.f24382h;
        fontScaleMapper.getScaleValue(context3);
        textView2.getContext().getResources().getDimensionPixelSize(R.dimen.permission_card_button_text_size);
        fontScaleMapper.getScaleValue(context3);
        textView2.setOnClickListener(new i(cVar, 1));
        textView.setOnClickListener(new i(cVar, 2));
        um.a aVarD = cVar.d();
        if (aVarD != null) {
            aVarD.mo181invoke();
        }
    }
}
