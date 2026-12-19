.class public abstract Landroidx/fragment/app/i0;
.super Landroidx/fragment/app/g0;
.source "SourceFile"


# instance fields
.field public final e:Landroid/app/Activity;

.field public final h:Landroid/content/Context;

.field public final i:Landroid/os/Handler;

.field public final j:Landroidx/fragment/app/y0;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/d0;)V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0}, Landroidx/fragment/app/g0;-><init>()V

    new-instance v1, Landroidx/fragment/app/y0;

    invoke-direct {v1}, Landroidx/fragment/app/y0;-><init>()V

    iput-object v1, p0, Landroidx/fragment/app/i0;->j:Landroidx/fragment/app/y0;

    iput-object p1, p0, Landroidx/fragment/app/i0;->e:Landroid/app/Activity;

    if-eqz p1, :cond_0

    iput-object p1, p0, Landroidx/fragment/app/i0;->h:Landroid/content/Context;

    iput-object v0, p0, Landroidx/fragment/app/i0;->i:Landroid/os/Handler;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "context == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
