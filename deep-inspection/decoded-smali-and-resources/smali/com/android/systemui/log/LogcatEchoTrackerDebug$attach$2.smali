.class public final Lcom/android/systemui/log/LogcatEchoTrackerDebug$attach$2;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/log/LogcatEchoTrackerDebug;->attach(Landroid/os/Looper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/log/LogcatEchoTrackerDebug;


# direct methods
.method public constructor <init>(Lcom/android/systemui/log/LogcatEchoTrackerDebug;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/log/LogcatEchoTrackerDebug$attach$2;->this$0:Lcom/android/systemui/log/LogcatEchoTrackerDebug;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    iget-object p0, p0, Lcom/android/systemui/log/LogcatEchoTrackerDebug$attach$2;->this$0:Lcom/android/systemui/log/LogcatEchoTrackerDebug;

    invoke-static {p0}, Lcom/android/systemui/log/LogcatEchoTrackerDebug;->access$clearCache(Lcom/android/systemui/log/LogcatEchoTrackerDebug;)V

    return-void
.end method
