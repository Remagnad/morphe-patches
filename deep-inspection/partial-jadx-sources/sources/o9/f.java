package o9;

import android.content.ContentProviderClient;
import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.util.Log;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import javax.inject.Inject;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class f implements LifecycleOwner, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LifecycleRegistry f18640e = new LifecycleRegistry(this);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final y1.a f18641h = new y1.a(this, Executors.newCachedThreadPool());

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinkedHashMap f18642i = new LinkedHashMap();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f18643j;

    @Inject
    public f() {
        ArrayList arrayList = new ArrayList();
        this.f18643j = arrayList;
        arrayList.add("command://com.android.settings.command/dark_mode");
    }

    public final MutableStateFlow a(Context context, String str) {
        LogTagBuildersKt.info(this, "getCommandView: " + str);
        if (str.length() == 0) {
            return null;
        }
        LinkedHashMap linkedHashMap = this.f18642i;
        Object objMutableStateFlow = linkedHashMap.get(str);
        if (objMutableStateFlow == null) {
            objMutableStateFlow = StateFlowKt.MutableStateFlow(null);
            linkedHashMap.put(str, objMutableStateFlow);
        }
        MutableStateFlow mutableStateFlow = (MutableStateFlow) objMutableStateFlow;
        try {
            wh.b bVarB = b(context, str, mutableStateFlow);
            this.f18641h.d(str);
            mutableStateFlow.setValue(bVarB);
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "getCommandView : " + e3.getMessage());
            mutableStateFlow.setValue(null);
        }
        return mutableStateFlow;
    }

    public final wh.b b(Context context, String str, MutableStateFlow mutableStateFlow) {
        vh.b bVar;
        y1.a aVar = this.f18641h;
        e eVar = new e(mutableStateFlow, this);
        aVar.getClass();
        boolean zIsNightModeActive = context.getResources().getConfiguration().isNightModeActive();
        Boolean bool = (Boolean) aVar.f25915f;
        if (bool != null && zIsNightModeActive != bool.booleanValue()) {
            tm.a.R("CommandLiveHost", "updateConfig: night mode");
            synchronized (((Map) aVar.f25911b)) {
                ((Map) aVar.f25911b).values().forEach(new com.honeyspace.gesture.presentation.g(2));
            }
        }
        aVar.f25915f = Boolean.valueOf(zIsNightModeActive);
        int i6 = 7;
        wh.b bVar2 = null;
        if (((Map) aVar.f25911b).get(str) != null) {
            vh.c cVar = (vh.c) ((Map) aVar.f25911b).get(str);
            synchronized (cVar) {
                cVar.f24564c = eVar;
                if (cVar.f24562a == null) {
                    wh.b bVar3 = new wh.b(context);
                    bVar3.setCommandViewListener(new androidx.picker.widget.g(i6, aVar, str));
                    cVar.f24562a = bVar3;
                    rh.a aVar2 = (rh.a) cVar.f24563b.getValue();
                    if (aVar.c(aVar2)) {
                        bVar3.setCommand(aVar2);
                    }
                }
                wh.b bVar4 = cVar.f24562a;
                if (bVar4 == null) {
                    Log.i("CommandLiveHost", "getCommandViewCached: fail to createCommandView " + str);
                } else {
                    aVar.a(bVar4, (rh.a) cVar.f24563b.getValue(), cVar.f24564c);
                    rh.a command = cVar.f24562a.getCommand();
                    if (command == null || !aVar.c(command)) {
                        Log.i("CommandLiveHost", "getCommandViewCached: invalid command state " + str + command);
                    } else {
                        bVar2 = cVar.f24562a;
                    }
                }
            }
        } else {
            StringBuilder sb2 = new StringBuilder("getNewCommandView: owner=");
            LifecycleOwner lifecycleOwner = (LifecycleOwner) aVar.f25912c;
            sb2.append(lifecycleOwner);
            sb2.append(" ctx=");
            sb2.append(context);
            Log.i("CommandLiveHost", sb2.toString());
            wh.b bVar5 = new wh.b(context);
            bVar5.setCommandViewListener(new androidx.picker.widget.g(i6, aVar, str));
            Uri uri = Uri.parse(str);
            Executor executor = (Executor) aVar.f25913d;
            Uri.Builder builder = new Uri.Builder();
            builder.scheme("content");
            builder.authority(uri.getAuthority());
            ContentProviderClient contentProviderClientAcquireContentProviderClient = context.getContentResolver().acquireContentProviderClient(builder.build());
            tm.a.R("CommandLiveData", "fromUri: uri=" + uri + " provider=" + contentProviderClientAcquireContentProviderClient);
            if (contentProviderClientAcquireContentProviderClient != null) {
                contentProviderClientAcquireContentProviderClient.close();
                bVar = new vh.b(context, uri, executor);
            } else {
                bVar = null;
            }
            if (bVar != null) {
                vh.c cVar2 = new vh.c(bVar5, bVar, eVar);
                ((Handler) aVar.f25914e).post(new androidx.emoji2.text.l(aVar, bVar, i6, context));
                vh.c cVar3 = (vh.c) ((Map) aVar.f25911b).put(str, cVar2);
                if (cVar3 != null) {
                    cVar3.f24563b.removeObservers(lifecycleOwner);
                }
            }
        }
        LogTagBuildersKt.info(this, "obtainCommandView: " + str + " " + bVar2);
        return bVar2;
    }

    @Override // androidx.lifecycle.LifecycleOwner
    public final Lifecycle getLifecycle() {
        return this.f18640e;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "CommandViewProvider";
    }
}
