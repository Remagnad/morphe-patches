.class public final Lue/c0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Lue/c0;

.field public static final e:Lue/c0;

.field public static final f:Lue/c0;

.field public static final g:Lue/c0;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lue/c0;

    const v1, 0x7f06006d

    const v2, 0x7f060072

    const v3, 0x7f060069

    invoke-direct {v0, v2, v3, v1}, Lue/c0;-><init>(III)V

    sput-object v0, Lue/c0;->d:Lue/c0;

    new-instance v0, Lue/c0;

    const v1, 0x7f06006e

    const v2, 0x7f060073

    const v3, 0x7f06006a

    invoke-direct {v0, v2, v3, v1}, Lue/c0;-><init>(III)V

    sput-object v0, Lue/c0;->e:Lue/c0;

    new-instance v0, Lue/c0;

    const v1, 0x7f060070

    const v2, 0x7f060075

    const v3, 0x7f06006c

    invoke-direct {v0, v2, v3, v1}, Lue/c0;-><init>(III)V

    sput-object v0, Lue/c0;->f:Lue/c0;

    new-instance v0, Lue/c0;

    const v1, 0x7f06006f

    const v2, 0x7f060074

    const v3, 0x7f06006b

    invoke-direct {v0, v2, v3, v1}, Lue/c0;-><init>(III)V

    sput-object v0, Lue/c0;->g:Lue/c0;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lue/c0;->a:I

    iput p2, p0, Lue/c0;->b:I

    iput p3, p0, Lue/c0;->c:I

    return-void
.end method
