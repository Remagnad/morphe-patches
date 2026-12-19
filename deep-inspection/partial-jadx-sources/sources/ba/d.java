package ba;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.hardware.display.DisplayManager;
import android.text.Selection;
import android.text.Spannable;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.util.Log;
import android.view.Display;
import android.view.View;
import android.widget.TextView;
import com.google.android.setupdesign.view.RichTextView;
import com.honeyspace.search.ui.honeypot.presentation.privacy.SearchPrivacyPolicyDetailsActivity;
import com.honeyspace.search.ui.honeypot.presentation.privacy.ThirdPartyAccessNoticeDetailsActivity;
import com.honeyspace.ui.common.widget.WidgetConstant;

/* JADX INFO: loaded from: classes.dex */
public final class d extends ClickableSpan {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3652a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f3653b;

    public /* synthetic */ d(Context context, int i6) {
        this.f3652a = i6;
        this.f3653b = context;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.text.style.ClickableSpan
    public final void onClick(View view) {
        int i6 = this.f3652a;
        Object obj = this.f3653b;
        switch (i6) {
            case 0:
                gi.k.m(view, WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME);
                Context context = (Context) obj;
                Intent intent = new Intent(context, (Class<?>) SearchPrivacyPolicyDetailsActivity.class);
                if (!(context instanceof Activity)) {
                    intent.addFlags(335544320);
                }
                context.startActivity(intent);
                break;
            case 1:
                gi.k.m(view, WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME);
                Context context2 = (Context) obj;
                Intent intent2 = new Intent(context2, (Class<?>) ThirdPartyAccessNoticeDetailsActivity.class);
                if (!(context2 instanceof Activity)) {
                    intent2.addFlags(335544320);
                }
                ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                if (new y3.c(context2).b()) {
                    Object systemService = context2.getSystemService("display");
                    gi.k.k(systemService, "null cannot be cast to non-null type android.hardware.display.DisplayManager");
                    Display[] displays = ((DisplayManager) systemService).getDisplays("com.samsung.android.hardware.display.category.DESKTOP");
                    gi.k.l(displays, "displays");
                    activityOptionsMakeBasic.setLaunchDisplayId((displays.length == 0) ^ true ? displays[0].getDisplayId() : 0);
                }
                context2.startActivity(intent2, activityOptionsMakeBasic.toBundle());
                break;
            default:
                boolean zD = view instanceof l7.a ? ((RichTextView) ((l7.a) view)).d(this) : false;
                if (!zD) {
                    for (Context context3 = view.getContext(); context3 instanceof ContextWrapper; context3 = ((ContextWrapper) context3).getBaseContext()) {
                    }
                }
                if (zD) {
                    view.cancelPendingInputEvents();
                } else {
                    Log.w("LinkSpan", "Dropping click event. No listener attached.");
                }
                if (view instanceof TextView) {
                    CharSequence text = ((TextView) view).getText();
                    if (text instanceof Spannable) {
                        Selection.setSelection((Spannable) text, 0);
                    }
                }
                break;
        }
    }

    @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
    public final void updateDrawState(TextPaint textPaint) {
        switch (this.f3652a) {
            case 2:
                super.updateDrawState(textPaint);
                textPaint.setUnderlineText(false);
                break;
            default:
                super.updateDrawState(textPaint);
                break;
        }
    }

    public d(String str) {
        this.f3652a = 2;
        this.f3653b = str;
    }
}
