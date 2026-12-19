.class public interface abstract Lcom/sec/android/app/launcher/plugins/pageindicator/PageIndicatorDelegate;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.PLUGIN_PAGE_INIDCATOR"
    version = 0x1
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/launcher/plugins/pageindicator/PageIndicatorDelegate$MarkerClickListener;
    }
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.PLUGIN_PAGE_INIDCATOR"

.field public static final VERSION:I = 0x1


# virtual methods
.method public changeIndicatorColorForExternal(Z)V
    .locals 0

    return-void
.end method

.method public deviceProfileChanged()V
    .locals 0

    return-void
.end method

.method public getPlusPageMarker()Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getZeroPageMarker()Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public hideCustomMarker(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public hideCustomMarker(Landroid/view/View;)V
    .locals 0

    .line 2
    return-void
.end method

.method public isNotFolderPageIndicatorInFolderState()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    return-void
.end method

.method public onMeasure(II)Landroid/util/Pair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 p0, 0x0

    return-object p0
.end method

.method public pauseAnimations()V
    .locals 0

    return-void
.end method

.method public abstract setActiveMarker(I)V
.end method

.method public setHomeMarker(I)V
    .locals 0

    return-void
.end method

.method public setMarkerClickListener(Lcom/sec/android/app/launcher/plugins/pageindicator/PageIndicatorDelegate$MarkerClickListener;)V
    .locals 0

    return-void
.end method

.method public abstract setMarkersCount(I)V
.end method

.method public setMarkersCountWithAnimation(I)V
    .locals 0

    return-void
.end method

.method public setPageIndicatorBorderView(Landroid/widget/ImageView;)V
    .locals 0

    return-void
.end method

.method public setPageIndicatorBorderVisibility(I)V
    .locals 0

    return-void
.end method

.method public setPageIndicatorView(Landroid/widget/LinearLayout;)V
    .locals 0

    return-void
.end method

.method public setPageIndicatorViewGravity(I)V
    .locals 0

    return-void
.end method

.method public setScroll(II)V
    .locals 0

    return-void
.end method

.method public setShouldAutoHide(Z)V
    .locals 0

    return-void
.end method

.method public setState(I)V
    .locals 0

    return-void
.end method

.method public setZeroPageContentDescription()V
    .locals 0

    return-void
.end method

.method public setup(Landroid/view/View;ZLjava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Z",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public showCustomMarker(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public showCustomMarker(Landroid/view/View;)V
    .locals 0

    .line 2
    return-void
.end method

.method public skipAnimationsToEnd()V
    .locals 0

    return-void
.end method

.method public update(Ljava/util/Observable;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public updateStackedWidgetIndicatorSize(Z)V
    .locals 0

    return-void
.end method
