package com.google.android.setupdesign.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.SurfaceTexture;
import android.graphics.drawable.Animatable;
import android.media.MediaPlayer;
import android.net.Uri;
import android.util.AttributeSet;
import android.util.Log;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import h7.d;
import java.io.IOException;
import java.util.Map;
import k7.b;
import n7.a;

/* JADX INFO: loaded from: classes.dex */
public class IllustrationVideoView extends TextureView implements Animatable, TextureView.SurfaceTextureListener, MediaPlayer.OnPreparedListener, MediaPlayer.OnSeekCompleteListener, MediaPlayer.OnInfoListener, MediaPlayer.OnErrorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f5487e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public MediaPlayer f5488h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5489i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f5490j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Surface f5491k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f5492l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f5493m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f5494n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f5495o;

    public IllustrationVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5487e = 1.0f;
        this.f5489i = 0;
        this.f5493m = true;
        this.f5494n = 0;
        this.f5495o = false;
        if (isInEditMode()) {
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.f16176h);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(1, 0);
        setPauseVideoWhenFinished(typedArrayObtainStyledAttributes.getBoolean(0, true));
        typedArrayObtainStyledAttributes.recycle();
        setVideoResource(resourceId);
        setScaleX(0.9999999f);
        setScaleX(0.9999999f);
        setSurfaceTextureListener(this);
    }

    private void setIsMediaPlayerLoading(boolean z2) {
        this.f5495o = z2;
        setVisibility(this.f5494n);
    }

    public final void a() {
        MediaPlayer mediaPlayer = this.f5488h;
        if (mediaPlayer != null) {
            mediaPlayer.release();
        }
        if (this.f5491k == null || this.f5489i == 0) {
            return;
        }
        MediaPlayer mediaPlayer2 = new MediaPlayer();
        this.f5488h = mediaPlayer2;
        mediaPlayer2.setSurface(this.f5491k);
        this.f5488h.setOnPreparedListener(this);
        this.f5488h.setOnSeekCompleteListener(this);
        this.f5488h.setOnInfoListener(this);
        this.f5488h.setOnErrorListener(this);
        int i6 = this.f5489i;
        try {
            this.f5488h.setDataSource(getContext(), Uri.parse("android.resource://" + this.f5490j + "/" + i6), (Map<String, String>) null);
            this.f5488h.prepareAsync();
        } catch (IOException e3) {
            Log.e("IllustrationVideoView", "Unable to set video data source: " + i6, e3);
        }
    }

    public final void b() {
        if (getWindowVisibility() != 0) {
            return;
        }
        Surface surface = this.f5491k;
        if (surface != null) {
            surface.release();
            this.f5491k = null;
        }
        SurfaceTexture surfaceTexture = getSurfaceTexture();
        if (surfaceTexture != null) {
            setIsMediaPlayerLoading(true);
            this.f5491k = new Surface(surfaceTexture);
        }
        if (this.f5491k != null) {
            a();
        } else {
            Log.i("IllustrationVideoView", "Surface is null");
        }
    }

    public float getAspectRatio() {
        return this.f5487e;
    }

    public int getCurrentPosition() {
        MediaPlayer mediaPlayer = this.f5488h;
        if (mediaPlayer == null) {
            return 0;
        }
        return mediaPlayer.getCurrentPosition();
    }

    public MediaPlayer getMediaPlayer() {
        return this.f5488h;
    }

    @Override // android.graphics.drawable.Animatable
    public final boolean isRunning() {
        MediaPlayer mediaPlayer = this.f5488h;
        return mediaPlayer != null && mediaPlayer.isPlaying();
    }

    @Override // android.media.MediaPlayer.OnErrorListener
    public final boolean onError(MediaPlayer mediaPlayer, int i6, int i10) {
        Log.w("IllustrationVideoView", "MediaPlayer error. what=" + i6 + " extra=" + i10);
        return false;
    }

    @Override // android.media.MediaPlayer.OnInfoListener
    public final boolean onInfo(MediaPlayer mediaPlayer, int i6, int i10) {
        if (i6 == 3) {
            setIsMediaPlayerLoading(false);
        }
        return false;
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        int size = View.MeasureSpec.getSize(i6);
        int size2 = View.MeasureSpec.getSize(i10);
        float f10 = size2;
        float f11 = size;
        float f12 = this.f5487e;
        if (f10 < f11 * f12) {
            size = (int) (f10 / f12);
        } else {
            size2 = (int) (f11 * f12);
        }
        super.onMeasure(View.MeasureSpec.makeMeasureSpec(size, 1073741824), View.MeasureSpec.makeMeasureSpec(size2, 1073741824));
    }

    @Override // android.media.MediaPlayer.OnPreparedListener
    public final void onPrepared(MediaPlayer mediaPlayer) {
        float videoHeight;
        this.f5492l = true;
        mediaPlayer.setLooping(true);
        if (mediaPlayer.getVideoWidth() <= 0 || mediaPlayer.getVideoHeight() <= 0) {
            Log.w("IllustrationVideoView", "Unexpected video size=" + mediaPlayer.getVideoWidth() + "x" + mediaPlayer.getVideoHeight());
            videoHeight = 0.0f;
        } else {
            videoHeight = mediaPlayer.getVideoHeight() / mediaPlayer.getVideoWidth();
        }
        if (Float.compare(this.f5487e, videoHeight) != 0) {
            this.f5487e = videoHeight;
            requestLayout();
        }
        if (getWindowVisibility() == 0) {
            start();
        }
    }

    @Override // android.media.MediaPlayer.OnSeekCompleteListener
    public final void onSeekComplete(MediaPlayer mediaPlayer) {
        if (this.f5492l) {
            mediaPlayer.start();
        } else {
            Log.e("IllustrationVideoView", "Seek complete but media player not prepared");
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i6, int i10) {
        setIsMediaPlayerLoading(true);
        b();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        MediaPlayer mediaPlayer = this.f5488h;
        if (mediaPlayer != null) {
            mediaPlayer.release();
            this.f5488h = null;
            this.f5492l = false;
        }
        Surface surface = this.f5491k;
        if (surface == null) {
            return true;
        }
        surface.release();
        this.f5491k = null;
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i6, int i10) {
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public final void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    @Override // android.view.View
    public final void onWindowFocusChanged(boolean z2) {
        super.onWindowFocusChanged(z2);
        if (z2) {
            start();
        } else {
            stop();
        }
    }

    @Override // android.view.View
    public final void onWindowVisibilityChanged(int i6) {
        super.onWindowVisibilityChanged(i6);
        if (i6 == 0) {
            if (this.f5491k == null) {
                b();
                return;
            }
            return;
        }
        MediaPlayer mediaPlayer = this.f5488h;
        if (mediaPlayer != null) {
            mediaPlayer.release();
            this.f5488h = null;
            this.f5492l = false;
        }
        Surface surface = this.f5491k;
        if (surface != null) {
            surface.release();
            this.f5491k = null;
        }
    }

    public void setPauseVideoWhenFinished(boolean z2) {
        this.f5493m = z2;
    }

    public void setVideoResource(int i6) {
        String packageName = getContext().getPackageName();
        if (i6 == this.f5489i && (packageName == null || packageName.equals(this.f5490j))) {
            return;
        }
        this.f5489i = i6;
        this.f5490j = packageName;
        a();
    }

    public void setVideoResourceEntry(d dVar) {
        int i6 = dVar.f12801c;
        int i10 = this.f5489i;
        String str = dVar.f12799a;
        if (i6 == i10 && (str == null || str.equals(this.f5490j))) {
            return;
        }
        this.f5489i = i6;
        this.f5490j = str;
        a();
    }

    @Override // android.view.View
    public void setVisibility(int i6) {
        this.f5494n = i6;
        if (this.f5495o && i6 == 0) {
            i6 = 4;
        }
        super.setVisibility(i6);
    }

    @Override // android.graphics.drawable.Animatable
    public final void start() {
        MediaPlayer mediaPlayer;
        if (!this.f5492l || (mediaPlayer = this.f5488h) == null || mediaPlayer.isPlaying()) {
            return;
        }
        this.f5488h.start();
    }

    @Override // android.graphics.drawable.Animatable
    public final void stop() {
        MediaPlayer mediaPlayer;
        if (this.f5493m && this.f5492l && (mediaPlayer = this.f5488h) != null) {
            mediaPlayer.pause();
        }
    }

    public void setVideoResourceEntry(a aVar) {
        throw null;
    }
}
