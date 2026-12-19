.class public final Llg/c;
.super Llg/a;
.source "SourceFile"


# instance fields
.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Landroid/net/Uri;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lv0/c;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p5}, Llg/a;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Lv0/c;)V

    const-string p3, "appID"

    iput-object p3, p0, Llg/c;->g:Ljava/lang/String;

    iput-object p1, p0, Llg/c;->i:Landroid/net/Uri;

    iput-object p2, p0, Llg/c;->h:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Llg/c;->k:Ljava/lang/String;

    iput-object p4, p0, Llg/c;->j:Ljava/lang/String;

    return-void
.end method
