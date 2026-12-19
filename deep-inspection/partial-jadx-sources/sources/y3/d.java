package y3;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.util.Log;
import android.view.SemBlurInfo;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import androidx.window.extensions.embedding.ActivityStack;
import androidx.window.extensions.embedding.SplitAttributes;
import androidx.window.extensions.embedding.SplitInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f25921a;

    public d() {
        this.f25921a = "DndUtils";
    }

    public final void a(float f10) {
        ((SemBlurInfo.Builder) this.f25921a).setBackgroundCornerRadius(f10);
    }

    public final void b(float f10, boolean z2) {
        ((SemBlurInfo.Builder) this.f25921a).setColorCurve(f10 * 0.0f, f10 * 14.0f, 0.0f, 255.0f, (z2 ? 2.4f : 146.6f) * f10, 255.0f - ((255.0f - (z2 ? 94.2f : 242.0f)) * f10));
    }

    public final void c(int i6) {
        ((SemBlurInfo.Builder) this.f25921a).setRadius(i6);
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00df  */
    public final void d(View view, AppItem appItem) {
        Bitmap bitmapCopy;
        UserHandle.semGetMyUserId();
        String packageName = appItem.getComponent().getComponentName().getPackageName();
        String className = appItem.getComponent().getComponentName().getClassName();
        int userId = appItem.getComponent().getUserId();
        Log.i((String) this.f25921a, "startDragNDrop: " + packageName + "/" + className);
        if (view == null || packageName == null || className == null) {
            return;
        }
        MutableLiveData<Drawable> icon = appItem.getIcon();
        if ((icon != null ? icon.getValue() : null) == null) {
            return;
        }
        Intent intent = new Intent();
        intent.setComponent(appItem.getComponent().getComponentName());
        intent.setAction("android.intent.action.MAIN");
        intent.addCategory("android.intent.category.LAUNCHER");
        Drawable value = appItem.getIcon().getValue();
        gi.k.j(value);
        Drawable drawable = value;
        if (drawable instanceof BitmapDrawable) {
            Bitmap bitmap = ((BitmapDrawable) drawable).getBitmap();
            if (bitmap != null) {
                bitmapCopy = bitmap.copy(Bitmap.Config.ARGB_8888, true);
            } else {
                bitmapCopy = null;
            }
        } else if (drawable.getBounds() != null) {
            Rect bounds = drawable.getBounds();
            int iWidth = !bounds.isEmpty() ? bounds.width() : drawable.getIntrinsicWidth();
            int iHeight = !bounds.isEmpty() ? bounds.height() : drawable.getIntrinsicHeight();
            if (iWidth <= 0) {
                iWidth = 1;
            }
            if (iHeight <= 0) {
                iHeight = 1;
            }
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iWidth, iHeight, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
            drawable.draw(canvas);
            bitmapCopy = bitmapCreateBitmap;
        } else {
            bitmapCopy = null;
        }
        if (bitmapCopy != null) {
            int width = bitmapCopy.getWidth();
            int height = bitmapCopy.getHeight();
            int i6 = 1;
            while (width * height * 4 > 186624) {
                width /= 2;
                height /= 2;
                i6 *= 2;
            }
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmapCopy, bitmapCopy.getWidth() / i6, bitmapCopy.getHeight() / i6, true);
            if (!gi.k.d(bitmapCopy, bitmapCreateScaledBitmap)) {
                bitmapCopy.recycle();
                bitmapCopy = bitmapCreateScaledBitmap;
            }
        } else {
            bitmapCopy = null;
        }
        Intent intent2 = new Intent();
        intent2.putExtra("android.intent.extra.shortcut.INTENT", intent);
        intent2.putExtra("android.intent.extra.shortcut.NAME", appItem.getLabel().getValue());
        intent2.putExtra("android.intent.extra.shortcut.ICON", bitmapCopy);
        if (userId != UserHandle.semGetMyUserId()) {
            intent2.putExtra("android.intent.extra.USER", UserHandle.getUserHandleForUid(userId));
        }
        intent2.setAction("com.android.launcher.action.INSTALL_SHORTCUT");
        intent2.putExtra("DragAndDropBinding", "DragAndDropBinding");
        intent2.putExtra("itemType", 1);
        view.startDragAndDrop(new ClipData(new ClipDescription("selectedUri", new String[]{"text/vnd.android.intent"}), new ClipData.Item(intent2)), new View.DragShadowBuilder(view), null, 256);
    }

    public final v e(SplitInfo splitInfo) {
        gi.k.m(splitInfo, "splitInfo");
        ActivityStack primaryActivityStack = splitInfo.getPrimaryActivityStack();
        gi.k.l(primaryActivityStack, "splitInfo.primaryActivityStack");
        List activities = primaryActivityStack.getActivities();
        gi.k.l(activities, "primaryActivityStack.activities");
        b bVar = new b(activities, primaryActivityStack.isEmpty());
        ActivityStack secondaryActivityStack = splitInfo.getSecondaryActivityStack();
        gi.k.l(secondaryActivityStack, "splitInfo.secondaryActivityStack");
        List activities2 = secondaryActivityStack.getActivities();
        gi.k.l(activities2, "secondaryActivityStack.activities");
        b bVar2 = new b(activities2, secondaryActivityStack.isEmpty());
        e eVar = (e) this.f25921a;
        SplitAttributes splitAttributes = splitInfo.getSplitAttributes();
        gi.k.l(splitAttributes, "splitInfo.splitAttributes");
        eVar.getClass();
        return new v(bVar, bVar2, e.c(splitAttributes));
    }

    public d(int i6) {
        this.f25921a = new SemBlurInfo.Builder(0);
    }

    public d(e eVar) {
        this.f25921a = eVar;
    }
}
