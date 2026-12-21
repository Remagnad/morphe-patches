package com.android.thememanager.mine.others;

import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.EditText;
import com.android.thememanager.basemodule.controller.t;
import com.android.thememanager.basemodule.resource.f;
import com.android.thememanager.basemodule.utils.e4;
import com.android.thememanager.basemodule.utils.h3;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import l3.e;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes8.dex */
public class ResourceExchangeActivity extends com.android.thememanager.basemodule.ui.b implements l3.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f71507a = 10;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            EventRecorder.a(view, "onClick");
            MethodRecorder.i(12279);
            ResourceExchangeActivity.this.z0();
            MethodRecorder.o(12279);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            EventRecorder.a(view, "onClick");
            MethodRecorder.i(12271);
            ResourceExchangeActivity.this.finish();
            MethodRecorder.o(12271);
        }
    }

    protected Intent A0(String str) {
        MethodRecorder.i(12277);
        Intent intent = new Intent(f.f59367m);
        intent.setClassName("com.android.thememanager", t.j(this.mResContext.getResourceCode()));
        intent.setData(Uri.parse(String.format(e.MN, str)));
        intent.putExtra(l3.c.wG, true);
        MethodRecorder.o(12277);
        return intent;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    protected int getContentViewResId() {
        MethodRecorder.i(12275);
        MethodRecorder.o(12275);
        return 0;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public String getPageTrackId() {
        MethodRecorder.i(12273);
        MethodRecorder.o(12273);
        return com.android.thememanager.basemodule.analysis.a.Cr;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    protected void initResourceContextOnce() {
        MethodRecorder.i(12278);
        this.mResContext = com.android.thememanager.basemodule.controller.a.e().g().a();
        MethodRecorder.o(12278);
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public boolean isOnlinePage() {
        MethodRecorder.i(12274);
        MethodRecorder.o(12274);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.b, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.q, androidx.activity.l, androidx.core.app.m, android.app.Activity
    public void onCreate(Bundle bundle) {
        EventRecorder.a(2, "com/android/thememanager/mine/others/ResourceExchangeActivity", "onCreate");
        MethodRecorder.i(12272);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/mine/others/ResourceExchangeActivity", "onCreate");
        super.onCreate(bundle);
        setContentView(com.android.thememanager.mine.c.n.Bd);
        findViewById(com.android.thememanager.mine.c.k.Ve).setOnClickListener(new a());
        findViewById(com.android.thememanager.mine.c.k.M5).setOnClickListener(new b());
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/mine/others/ResourceExchangeActivity", "onCreate");
        MethodRecorder.o(12272);
    }

    protected void z0() {
        MethodRecorder.i(12276);
        int i10 = com.android.thememanager.mine.c.k.f68911ye;
        String string = ((EditText) findViewById(i10)).getText().toString();
        if (TextUtils.isEmpty(string)) {
            h3.i(com.android.thememanager.mine.c.s.ID, 0);
            MethodRecorder.o(12276);
            return;
        }
        if (string.length() < 10) {
            h3.i(com.android.thememanager.mine.c.s.UD, 0);
            MethodRecorder.o(12276);
        } else {
            if (!com.thememanager.network.c.q()) {
                h3.i(com.android.thememanager.mine.c.s.cy, 0);
                MethodRecorder.o(12276);
                return;
            }
            Intent intentA0 = A0(string);
            if (intentA0 != null) {
                startActivity(intentA0);
                e4.A(this, findViewById(i10));
            }
            MethodRecorder.o(12276);
        }
    }
}
