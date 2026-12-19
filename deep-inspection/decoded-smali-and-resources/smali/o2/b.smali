.class public final Lo2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln2/b;


# instance fields
.field public final a:Ln2/c;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/List;


# direct methods
.method public constructor <init>(Ln2/c;Ljava/lang/String;Ljava/util/List;)V
    .locals 1

    const-string v0, "group"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appDataList"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo2/b;->a:Ln2/c;

    iput-object p2, p0, Lo2/b;->b:Ljava/lang/String;

    iput-object p3, p0, Lo2/b;->c:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final f()Ln2/c;
    .locals 0

    iget-object p0, p0, Lo2/b;->a:Ln2/c;

    return-object p0
.end method
