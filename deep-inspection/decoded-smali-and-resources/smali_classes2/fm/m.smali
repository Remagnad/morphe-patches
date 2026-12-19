.class public abstract Lfm/m;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lw8/h0;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lw8/h0;

    const/16 v1, 0x16

    invoke-direct {v0, v1}, Lw8/h0;-><init>(I)V

    sput-object v0, Lfm/m;->a:Lw8/h0;

    return-void
.end method

.method public static a(Ljava/lang/String;Lfm/p;)V
    .locals 2

    const-string v0, "https://vulcan.branch.io/configuration/"

    const-string v1, ".json"

    invoke-static {v0, p0, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lr6/c;

    const/16 v1, 0xc

    invoke-direct {v0, v1, p1}, Lr6/c;-><init>(ILjava/lang/Object;)V

    sget-object p1, Lfm/m;->a:Lw8/h0;

    invoke-virtual {p1, p0, v0}, Lw8/h0;->o(Ljava/lang/String;Lr6/c;)V

    return-void
.end method
