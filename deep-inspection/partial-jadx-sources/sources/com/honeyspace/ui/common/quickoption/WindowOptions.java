package com.honeyspace.ui.common.quickoption;

import android.app.ActivityOptions;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.UserHandle;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.honeyspace.common.reflection.ContextReflection;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import gi.k;
import java.net.URISyntaxException;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class WindowOptions implements View.OnClickListener {
    private final um.a close;
    private final Context context;
    private final HoneyPot honeyPot;
    private final HoneySharedData honeySharedData;
    private final PopupAnchorInfo itemInfo;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.WindowOptions$onClick$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.WindowOptions$onClick$1", f = "WindowOptions.kt", i = {}, l = {69}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return WindowOptions.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(WindowOptions.this.honeySharedData, "CloseMultiInstanceRunningApps");
                if (event != null) {
                    BaseItem itemInfo = WindowOptions.this.itemInfo.getItemInfo();
                    k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                    ArrayList<Integer> runningTaskIdList = ((AppItem) itemInfo).getRunningTaskIdList();
                    this.label = 1;
                    if (event.emit(runningTaskIdList, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public WindowOptions(Context context, HoneySharedData honeySharedData, HoneyPot honeyPot, PopupAnchorInfo popupAnchorInfo, um.a aVar) {
        k.m(context, "context");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeyPot, "honeyPot");
        k.m(popupAnchorInfo, "itemInfo");
        k.m(aVar, "close");
        this.context = context;
        this.honeySharedData = honeySharedData;
        this.honeyPot = honeyPot;
        this.itemInfo = popupAnchorInfo;
        this.close = aVar;
    }

    private final boolean startActivityAsMultiInstance(Context context, Intent intent, UserHandle userHandle) {
        Intent uri;
        String string;
        DisplayHelper displayHelper = new DisplayHelper(context);
        Intent intent2 = new Intent(intent);
        intent2.addFlags(268435456);
        ActivityOptions classicDexActivityOptions = displayHelper.getClassicDexActivityOptions();
        zn.b.d(classicDexActivityOptions).b("setStartedFromWindowTypeLauncher", Boolean.TRUE);
        try {
            Bundle extras = intent2.getExtras();
            if (extras == null || (string = extras.getString("shortcutIntent")) == null) {
                uri = null;
            } else {
                try {
                    uri = Intent.parseUri(string, 0);
                } catch (URISyntaxException unused) {
                    uri = null;
                }
            }
            if (uri != null) {
                context.sendBroadcast(uri);
            } else {
                new ContextReflection().startActivityAsUser(context, intent2, classicDexActivityOptions != null ? classicDexActivityOptions.toBundle() : null, userHandle);
            }
            return true;
        } catch (ActivityNotFoundException unused2) {
            Toast.makeText(context, R.string.activity_not_found, 0).show();
            return false;
        } catch (IllegalStateException unused3) {
            Toast.makeText(context, R.string.activity_not_found, 0).show();
            return false;
        } catch (SecurityException unused4) {
            Toast.makeText(context, R.string.activity_not_found, 0).show();
            return false;
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Integer numValueOf = view != null ? Integer.valueOf(view.getId()) : null;
        int i6 = R.id.close_btn;
        if (numValueOf != null && numValueOf.intValue() == i6) {
            BuildersKt__Builders_commonKt.launch$default(this.honeyPot.getHoneyPotScope(), null, null, new AnonymousClass1(null), 3, null);
            this.close.mo181invoke();
            return;
        }
        int i10 = R.id.open_in_new_window;
        if (numValueOf != null && numValueOf.intValue() == i10) {
            Intent intent = new Intent();
            BaseItem itemInfo = this.itemInfo.getItemInfo();
            k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            intent.setComponent(((AppItem) itemInfo).getComponent().getComponentName());
            BaseItem itemInfo2 = this.itemInfo.getItemInfo();
            k.k(itemInfo2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            startActivityAsMultiInstance(this.context, intent, ((AppItem) itemInfo2).getComponent().getUser());
            this.close.mo181invoke();
        }
    }

    public final void setupWindowOptions(View view) {
        k.m(view, "inflatedView");
        LinearLayout linearLayout = (LinearLayout) view.findViewById(R.id.close_btn);
        LinearLayout linearLayout2 = (LinearLayout) view.findViewById(R.id.open_in_new_window);
        TextView textView = (TextView) linearLayout.findViewById(R.id.close_btn_text);
        ImageView imageView = (ImageView) linearLayout.findViewById(R.id.close_btn_image);
        ((TextView) linearLayout2.findViewById(R.id.open_in_new_text)).setText(R.string.window_options_open_in_new_window);
        if (!this.itemInfo.isMultiInstanceSupported()) {
            linearLayout2.setVisibility(8);
            imageView.setBackgroundResource(R.drawable.quick_options_close);
            textView.setText(R.string.window_options_close);
        } else if (this.itemInfo.isMultiInstanceSupported()) {
            linearLayout2.setVisibility(0);
            BaseItem itemInfo = this.itemInfo.getItemInfo();
            k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            if (((AppItem) itemInfo).checkMultiInstanceOpen()) {
                imageView.setBackgroundResource(R.drawable.quick_options_close_all);
                textView.setText(R.string.window_options_close_all);
            } else {
                imageView.setBackgroundResource(R.drawable.quick_options_close);
                textView.setText(R.string.window_options_close);
            }
        }
        linearLayout.setOnClickListener(this);
        linearLayout2.setOnClickListener(this);
    }
}
