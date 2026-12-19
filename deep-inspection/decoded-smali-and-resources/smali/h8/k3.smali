.class public final Lh8/k3;
.super Ljava/lang/Exception;
.source "SourceFile"


# instance fields
.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    const-string v0, "Failed to invoke secure layer capture api"

    iput-object v0, p0, Lh8/k3;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getMessage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lh8/k3;->e:Ljava/lang/String;

    return-object p0
.end method
