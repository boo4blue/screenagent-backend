.class public final synthetic Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/OverlayService;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;IILandroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$0:Lcom/freebuff/screenagent/OverlayService;

    iput-object p2, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$2:I

    iput p4, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$3:I

    iput-object p5, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$4:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$0:Lcom/freebuff/screenagent/OverlayService;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$2:I

    iget v3, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$3:I

    iget-object v4, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;->f$4:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/freebuff/screenagent/OverlayService;->lambda$takeScreenshotAttachment$25$com-freebuff-screenagent-OverlayService(Ljava/lang/String;IILandroid/graphics/Bitmap;)V

    return-void
.end method
