package wb;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import androidx.appcompat.widget.AppCompatTextView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.honeypots.homescreen.pageedit.PageEditPanel;
import com.sec.android.app.launcher.R;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends AppCompatTextView implements LogTag {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f24997i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f24998e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f24999h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f24998e = "PageEditButton";
        this.f24999h = i4.e.n(context, 23);
    }

    private final GlobalSettingsDataSource getGlobalSettingsDataSource() {
        return (GlobalSettingsDataSource) this.f24999h.getValue();
    }

    private final PageEditPanel getPageEditPanel() {
        ViewParent parent = getParent();
        k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.homescreen.pageedit.PageEditPanel");
        return (PageEditPanel) parent;
    }

    public abstract String getClickEventId();

    public final d getManager() {
        return getPageEditPanel().getManager();
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f24998e;
    }

    public abstract void onClick(View view);

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        Integer num = (Integer) getGlobalSettingsDataSource().get(GlobalSettingKeys.INSTANCE.getBUTTON_BACKGROUND_ENABLED()).getValue();
        if (num == null || num.intValue() != 0) {
            setBackgroundResource(R.drawable.panel_btn_bg);
        }
        setOnClickListener(new e2.a(18, this));
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 0) {
            setAlpha(0.5f);
        } else {
            boolean z2 = true;
            if ((numValueOf == null || numValueOf.intValue() != 1) && (numValueOf == null || numValueOf.intValue() != 3)) {
                z2 = false;
            }
            if (z2) {
                setAlpha(1.0f);
            }
        }
        return super.onTouchEvent(motionEvent);
    }
}
