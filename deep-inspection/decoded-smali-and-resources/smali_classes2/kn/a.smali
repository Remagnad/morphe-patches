.class public final Lkn/a;
.super Lkn/b;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 13

    new-instance v12, Lln/c;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v6, "    "

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, "type"

    const/4 v10, 0x0

    sget-object v11, Lmn/b;->a:Lmn/a;

    move-object v0, v12

    invoke-direct/range {v0 .. v11}, Lln/c;-><init>(ZZZZZLjava/lang/String;ZZLjava/lang/String;ZLmn/a;)V

    invoke-direct {p0, v12}, Lkn/b;-><init>(Lln/c;)V

    return-void
.end method
