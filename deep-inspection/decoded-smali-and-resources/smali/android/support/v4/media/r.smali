.class public final Landroid/support/v4/media/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Z


# instance fields
.field public final a:Landroid/support/v4/media/h;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-string v0, "MediaBrowserCompat"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/support/v4/media/r;->b:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/ComponentName;Lf9/b2;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/support/v4/media/h;

    invoke-direct {v0, p1, p2, p3}, Landroid/support/v4/media/h;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Lf9/b2;)V

    iput-object v0, p0, Landroid/support/v4/media/r;->a:Landroid/support/v4/media/h;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 0

    iget-object p0, p0, Landroid/support/v4/media/r;->a:Landroid/support/v4/media/h;

    iget-object p0, p0, Landroid/support/v4/media/f;->b:Landroid/media/browse/MediaBrowser;

    invoke-virtual {p0}, Landroid/media/browse/MediaBrowser;->isConnected()Z

    move-result p0

    return p0
.end method
