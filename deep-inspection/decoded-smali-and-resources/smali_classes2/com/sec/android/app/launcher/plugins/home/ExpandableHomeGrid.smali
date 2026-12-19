.class public interface abstract Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/Plugin;


# annotations
.annotation runtime Lcom/sec/android/app/launcher/plugins/annotations/ProvidesInterface;
    action = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXPANDABLE_HOME_GRID"
    version = 0x2
.end annotation


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXPANDABLE_HOME_GRID"

.field public static final VERSION:I = 0x2


# virtual methods
.method public abstract disablePreference()V
.end method

.method public abstract getHomeNumColumns()I
.end method

.method public abstract getHomeNumRows()I
.end method

.method public abstract isWidgetResize()Z
.end method

.method public abstract setCurrentHomeGrid(II)V
.end method

.method public abstract setCurrentWidgetResize(Z)V
.end method

.method public abstract setup(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method
