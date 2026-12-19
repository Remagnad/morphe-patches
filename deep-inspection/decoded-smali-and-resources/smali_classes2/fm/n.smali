.class public final Lfm/n;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Ljava/lang/String;

.field public final c:Lfm/k;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lfm/n;->a:Ljava/util/HashMap;

    sget-object v0, Lfm/k;->h:Lfm/k;

    iput-object v0, p0, Lfm/n;->c:Lfm/k;

    iput-object p1, p0, Lfm/n;->b:Ljava/lang/String;

    return-void
.end method
