package com.android.thememanager.mine.others;

import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.EditText;
import com.android.thememanager.basemodule.controller.p;
import com.android.thememanager.basemodule.resource.e;
import com.android.thememanager.basemodule.ui.BaseActivity;
import com.android.thememanager.basemodule.utils.d3;
import com.android.thememanager.basemodule.utils.i2;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import com.thememanager.network.NetworkHelper;

/* JADX INFO: loaded from: classes4.dex */
public class ResourceExchangeActivity extends BaseActivity implements a3.c {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final int f51734o = 10;

    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            EventRecorder.a(view, "onClick");
            MethodRecorder.i(10382);
            ResourceExchangeActivity.this.C1();
            MethodRecorder.o(10382);
        }
    }

    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            EventRecorder.a(view, "onClick");
            MethodRecorder.i(10371);
            ResourceExchangeActivity.this.finish();
            MethodRecorder.o(10371);
        }
    }

    protected void C1() {
        MethodRecorder.i(10376);
        int i10 = com.android.thememanager.mine.c.k.Zb;
        String string = ((EditText) findViewById(i10)).getText().toString();
        if (TextUtils.isEmpty(string)) {
            i2.i(com.android.thememanager.mine.c.s.Nw, 0);
            MethodRecorder.o(10376);
            return;
        }
        if (string.length() < 10) {
            i2.i(com.android.thememanager.mine.c.s.Zw, 0);
            MethodRecorder.o(10376);
        } else {
            if (!NetworkHelper.q()) {
                i2.i(com.android.thememanager.mine.c.s.ft, 0);
                MethodRecorder.o(10376);
                return;
            }
            Intent intentD1 = D1(string);
            if (intentD1 != null) {
                startActivity(intentD1);
                d3.z(this, findViewById(i10));
            }
            MethodRecorder.o(10376);
        }
    }

    protected Intent D1(String str) {
        MethodRecorder.i(10377);
        Intent intent = new Intent(e.f40967m);
        intent.setClassName("com.android.thememanager", p.j(this.f41159f.getResourceCode()));
        intent.setData(Uri.parse(String.format(a3.e.P7, str)));
        intent.putExtra(a3.c.X0, true);
        MethodRecorder.o(10377);
        return intent;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    protected int Y0() {
        MethodRecorder.i(10375);
        MethodRecorder.o(10375);
        return 0;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public String h1() {
        MethodRecorder.i(10373);
        MethodRecorder.o(10373);
        return com.android.thememanager.basemodule.analysis.a.xh;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    protected void o1() {
        MethodRecorder.i(10378);
        this.f41159f = com.android.thememanager.basemodule.controller.a.d().f().a();
        MethodRecorder.o(10378);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.BaseActivity, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        EventRecorder.a(2, "com/android/thememanager/mine/others/ResourceExchangeActivity", "onCreate");
        MethodRecorder.i(10372);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/mine/others/ResourceExchangeActivity", "onCreate");
        super.onCreate(bundle);
        setContentView(com.android.thememanager.mine.c.n.f49662hb);
        findViewById(com.android.thememanager.mine.c.k.f49291oc).setOnClickListener(new a());
        findViewById(com.android.thememanager.mine.c.k.f49388v4).setOnClickListener(new b());
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/mine/others/ResourceExchangeActivity", "onCreate");
        MethodRecorder.o(10372);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public boolean s1() {
        MethodRecorder.i(10374);
        MethodRecorder.o(10374);
        return false;
    }
}
