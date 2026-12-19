.class public interface abstract Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.PLUGIN_FINDER_ACCESS"
    version = 0x2
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin$Screen;
    }
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.PLUGIN_FINDER_ACCESS"

.field public static final VERSION:I = 0x2


# virtual methods
.method public abstract onExpandPanelSettingChanged(Z)V
.end method

.method public setup(Ljava/util/function/BiConsumer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    return-void
.end method
