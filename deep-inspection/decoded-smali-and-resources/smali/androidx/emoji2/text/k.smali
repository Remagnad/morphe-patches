.class public final Landroidx/emoji2/text/k;
.super Landroidx/emoji2/text/f;
.source "SourceFile"


# static fields
.field public static final d:Lw6/e;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lw6/e;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lw6/e;-><init>(I)V

    sput-object v0, Landroidx/emoji2/text/k;->d:Lw6/e;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 2
    new-instance v0, Lt5/e;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lt5/e;-><init>(Landroid/content/Context;I)V

    invoke-direct {p0, v0}, Landroidx/emoji2/text/f;-><init>(Landroidx/emoji2/text/i;)V

    .line 3
    iput v1, p0, Landroidx/emoji2/text/f;->b:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lv0/c;)V
    .locals 1

    .line 1
    new-instance v0, Landroidx/emoji2/text/s;

    invoke-direct {v0, p1, p2}, Landroidx/emoji2/text/s;-><init>(Landroid/content/Context;Lv0/c;)V

    invoke-direct {p0, v0}, Landroidx/emoji2/text/f;-><init>(Landroidx/emoji2/text/i;)V

    return-void
.end method
