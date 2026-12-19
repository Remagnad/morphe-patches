.class public final enum Lfm/k;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum h:Lfm/k;

.field public static final synthetic i:[Lfm/k;


# instance fields
.field public final e:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 8

    new-instance v0, Lfm/k;

    const-string v1, "QUERY_HINT_RESULTS"

    const/4 v2, 0x0

    const-string v3, "query_hint"

    invoke-direct {v0, v1, v2, v3}, Lfm/k;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    new-instance v1, Lfm/k;

    const-string v3, "AUTOSUGGEST_RESULTS"

    const/4 v4, 0x1

    const-string v5, "autosuggest"

    invoke-direct {v1, v3, v4, v5}, Lfm/k;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    new-instance v3, Lfm/k;

    const-string v5, "UNSPECIFIED"

    const/4 v6, 0x2

    const-string v7, "unspecified"

    invoke-direct {v3, v5, v6, v7}, Lfm/k;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lfm/k;->h:Lfm/k;

    const/4 v5, 0x3

    new-array v5, v5, [Lfm/k;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lfm/k;->i:[Lfm/k;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lfm/k;->e:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lfm/k;
    .locals 1

    const-class v0, Lfm/k;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lfm/k;

    return-object p0
.end method

.method public static values()[Lfm/k;
    .locals 1

    sget-object v0, Lfm/k;->i:[Lfm/k;

    invoke-virtual {v0}, [Lfm/k;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfm/k;

    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lfm/k;->e:Ljava/lang/String;

    return-object p0
.end method
