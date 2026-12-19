package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatImageButton;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySystemController;
import e2.a;
import gi.k;
import ie.a1;
import java.util.Locale;
import mm.j;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class VoiceSearchIcon extends AppCompatImageButton implements LogTag {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f7405n = 0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f7406j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public HoneySystemController f7407k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public c f7408l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f7409m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public VoiceSearchIcon(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7406j = "VoiceSearchIcon";
        this.f7409m = k.G(new a1(context, 7));
    }

    public static void a(VoiceSearchIcon voiceSearchIcon) {
        k.m(voiceSearchIcon, "this$0");
        HoneySystemController honeySystemController = voiceSearchIcon.f7407k;
        if (honeySystemController == null) {
            k.Z("honeySystemController");
            throw null;
        }
        Intent globalVoiceRecognitionIntent = voiceSearchIcon.getGlobalVoiceRecognitionIntent();
        c cVar = voiceSearchIcon.f7408l;
        if (cVar == null) {
            k.Z("callback");
            throw null;
        }
        honeySystemController.startActivity(globalVoiceRecognitionIntent, cVar);
        SALogging saLogging = voiceSearchIcon.getSaLogging();
        Context context = voiceSearchIcon.getContext();
        k.l(context, "context");
        SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.WIDGET_LIST, SALogging.Constants.Event.WIDGET_VOICE_SEARCH, 0L, null, null, 56, null);
    }

    private final Intent getGlobalVoiceRecognitionIntent() {
        Context context = getContext();
        k.l(context, "context");
        if (Rune.Companion.getSUPPORT_CHINA_MODEL() || context.getPackageManager().resolveActivity(getGoogleVoiceIntent(), PackageManager.ResolveInfoFlags.of(QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE)) == null) {
            Intent intent = new Intent("samsung.honeyboard.honeyvoice.action.RECOGNIZE_SPEECH");
            intent.putExtra("samsung.honeyboard.extra.RESULTS", Locale.getDefault().toString());
            intent.putExtra("android.speech.extra.MAX_RESULTS", 5);
            return intent;
        }
        Intent intent2 = new Intent("android.speech.action.RECOGNIZE_SPEECH");
        intent2.putExtra("android.speech.extra.PROMPT", "Speak now");
        intent2.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
        intent2.putExtra("android.speech.extra.MAX_RESULTS", 5);
        return intent2;
    }

    private final Intent getGoogleVoiceIntent() {
        Intent intent = new Intent("android.speech.action.RECOGNIZE_SPEECH");
        intent.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
        return intent;
    }

    private final SALogging getSaLogging() {
        return (SALogging) this.f7409m.getValue();
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7406j;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        setOnClickListener(new a(23, this));
    }

    public final void setResultCallback(c cVar) {
        k.m(cVar, "resultCallback");
        this.f7408l = cVar;
    }

    public final void setSystemController(HoneySystemController honeySystemController) {
        k.m(honeySystemController, "honeySystemController");
        this.f7407k = honeySystemController;
    }
}
