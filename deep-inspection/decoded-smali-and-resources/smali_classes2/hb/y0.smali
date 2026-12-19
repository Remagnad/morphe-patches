.class public final enum Lhb/y0;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum e:Lhb/y0;

.field public static final enum h:Lhb/y0;

.field public static final enum i:Lhb/y0;

.field public static final synthetic j:[Lhb/y0;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Lhb/y0;

    const-string v1, "COLOR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lhb/y0;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lhb/y0;->e:Lhb/y0;

    new-instance v1, Lhb/y0;

    const-string v3, "COLOR_CANCEL"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lhb/y0;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lhb/y0;->h:Lhb/y0;

    new-instance v3, Lhb/y0;

    const-string v5, "ADD_APPS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lhb/y0;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lhb/y0;->i:Lhb/y0;

    const/4 v5, 0x3

    new-array v5, v5, [Lhb/y0;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lhb/y0;->j:[Lhb/y0;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lhb/y0;
    .locals 1

    const-class v0, Lhb/y0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lhb/y0;

    return-object p0
.end method

.method public static values()[Lhb/y0;
    .locals 1

    sget-object v0, Lhb/y0;->j:[Lhb/y0;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lhb/y0;

    return-object v0
.end method
