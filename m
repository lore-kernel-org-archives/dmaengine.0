Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062246;
	b=m1CD7UjERBzdBlzaVOiIOygLcGkb5mr7PwENeqvIevom0d0U+/dnwYtR4EhSk0DYz7F1
	 wblW8D594FPDrm4ubOui2fcQycKoV0SyLFU0xbU7Lx3y+fTNvHAJBu5m84fdNEhNTQFaf
	 bD7fPoaIjCBola0NQcKO5Fj6CAyPBbaTVLmpOMagH+DhWRDKpNGyc3bmfHNMBhmZ727Ol
	 9ZK12O8C+cK802PXRMblScAN4nq4n7I/dRy/PgEcsVZ4iDIiyG67h2e5HnboeLGy83tE0
	 wkNXQckVHg5x+v30Va1eTOTutxNc8Ex/VdODT9ZJFkPeC0qafSXKNw4EJTCYyYQYA1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
	b=1LOW4lLygSkKP0lKfo2PEV51GU0e+jHRnQATl2l8I+qmZp0dyIEIj/GS1Fu5EACCmH1/
	 kK/ndTf7ZcB1Xv4E/M5KP00IIG7eHmvUvLoSOJirXDD32EzMmORM1ndWS7CyTuvxZdP0K
	 yEXvmJx96ENQpF+U8oxJkYzij9rIdIeWPJdgx4WF/nCKtUuBCK9c8xgpDtVbC+mpxa2Vi
	 EXE+4a1wLTDXk6tjsE9HZoYo1Y+GiAsaOE0Y+qCvD5+Eb94nXdc4qlmteVERtnSsUgzDt
	 nrgmiZP3hF70qbUvX4ArOJARYG2MISb4eY9BDhIBph7BG5OFXv15Irm1esd7xHX1HJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki0figd8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9857A606A329
	for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 18:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9857A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki0figd8
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2c8141dc6so5661808137.1
        for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 10:10:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062244; cv=none;
        d=google.com; s=arc-20260327;
        b=BvOODfTstJXAr/rOEoyN7X1+xm8TLo5jo/gzznxzb2oR2aqu6yr3A6COo5T6uIGAPF
         bgkJzbkQq9NBa9TtLtI55b4Xv7UOsDuoPnbBxFqiN7Q9Twtp4ro44f+e3rDshEBq/uPP
         /7Wlhjtpfw4mXAEyjKD9RxqufncEJd3Gnt3qvwGe4GsazenXp7iZxEa2CtyZbHc8Xq6q
         8ovjb3LgjzDGKs4Y6stSMQdrF3+WsQvehxAr7gym7ToO25GaccBbLe0lxGJVMMgrxw9m
         xn1tcqEiS/mO8ykB5YATZgiTSVVD7JrjnGS61hJh8tyNAdlxlPQXkaOTqkChQ/W9+eli
         jzNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        fh=O/WTsgMloxS96t0wjQfImGjDe6dgaCYPMuD/pF22pm8=;
        b=B0bHft+iynnnxT9vIoCrsSFprQgEhj02JGrq6GhR3pgcDvg6YNy8/pMLQ0mWVbfUqz
         opek/7CHyKD0daCFr47UYQfGvNxjkCBVb5rGXCmz5Kv3kkyXfcwIvhI/HsOacwak9m0U
         xzyONfbuBomRLZ4X9xiCuyrqZW1H7jKYeZrbUbWFZzGuUm7wsi/e6+W0JruGMkm7gQwY
         gsWhZu8r2xEVnD5ishz0PWAEFddf4kvNrJJRvUoDNQV4Zla4l1Pm90gUL5OXyU91k1OW
         R/0nQHUvjaY6g4Wvrid5/2/Cnq/xcDwNi+yNz4YkpKC2mmOdzF0SkHdDbsqj34XG6AQC
         AJVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062244; x=1796667044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        b=Ki0figd8wyKVX7A4VV8lpSPVDARzEKGxvqvVNXaq3TNUjEIUUn1nc/ezq8D4vEd4gh
         kM36rNYnjNzMFG3jhOB9LVeb94ak6ialEgWCDYPOLSESuQT06pTiujIMpA7DGuw0/a0Z
         t6MN/f7PkLUdb2654yZAOE6wynFVz8UdS3t1GW+Bo+Bt2oHcIX6V6U0bWSTnmLu2tAK1
         fD2ZIyvyenzMoy0wlfkuwBKnHxvntgoAT3+a4agvSTMm9iVVuKBlHGxZkkH28/7urlnA
         2cQp7ZBD6MtKXq/6AvljSTR7wJu6WVNsDH9Jbdpi7snU8AQdairi5jR7D6oWGvT2czBG
         2+gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062244; x=1796667044;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GNxw2XU0LkHwlqFid5oCx9IcVGllzNknN65iJr4Tv8=;
        b=Ya/G4cNHVmmFpqTfRJgbBDsSgkDG0cbWc8fTneB9jOubrIfzDWXQwp27wzOAuVaBJs
         YnWf1uiRIgPACFpn/gg8PGtm3jAyk+6R4/ophGwgd2OxLhF4sZY01fOzqU/howLFjW+Q
         6DQADTZaZ5hI4u3upN8JaxljXQqa/qDjkes0eiKWB7/CS9Px3BKjVCxG63Ng/fxbWNaK
         unrSYJeoJ8wlJk+36GYEFZ4xWa0kOesxnruBVnZgm/H3Ifh6w7ALvExXi70QzOc1oUIZ
         P1b9BEpsBdgvr2sJXZAVdPDZsWj1Nt1/hT1BFnWs4K8bVDxD+m+kn5GJab+urRRedykI
         +K8w==
X-Forwarded-Encrypted: i=1; AL+hErHCK2nr4d/A7a5o7JDn1V9qCfTPzDV+HNA8k1nRkh73cgc4hPiYEMEI03+2wvWOpS644FzoGmBt39o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9r8bVtxgC3/GSdWjTbqQlYpd9jDp2E1qc/nFPnvz5bR3VQOpUm
	1JCx2q2tvMU07KNTkkEeCaJxstOuLhFUUjJQEOLuJXtqljU4l4Fo3I//XzX5DKmPnuMW/f5rSwz
	EBMC46JFhPtryz1uQ3FVkuKwbxFrt3AM=
X-Gm-Gg: AZFdTZcX6xyj+/q5dCkkgQaFsrPuzpT0JDUXmtkkXxcYATP6QkNXQIIN7fNOu6hmizP
	rc4gFqspGBekA0kJwEd6wHkbHzldQR0ihVIbIhhtqP2wwklX/mkZcvJzjAGa8YLZJOl1Vc+BguD
	t69HgKtdckfhK4UE7GnCp7eAJCiHtoQ8I+Aj7OmIXzCxmCCA3Td+6A1rXR7DDvzjrIFgTdvY/lh
	RkRlv7Q1yyOvuZ6Wgfe+lXNqTmIgsaEPMfIdVsrUz0gX1Gzc9kklIjE+Hguf0W5lKUY0x83h77o
	m0mCoKfUpKUbPnT9VbvyGOpPeo4IA9m7l42yQOxa+euUDu976vRDWv1P6eEig62lmmd5uQ+wHlr
	CA8DfkS+Plq74tffkJmv+eHhdvBhL0zf0xmIU2nUr+7D95Gvb85iwnCRJAbJguStAvo2l3y0KZO
	ts23pvnrXH04raoNmrJVB8+qtMS/f/NN3/iZU1QmS6yaXhWSCEWfMFw8cwPzI5OICBZ8PkRTCS/
	xo9LbnGP3qLc5XrqijNsNVsWEZkKhA=
X-Received: by 2002:a05:6102:548a:b0:7d0:5688:f4fd with SMTP id
 ada2fe7eead31-7d739440c46mr20910688137.17.1796062244117; Mon, 30 Nov 2026
 10:10:44 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121-submit-dw-dma-synchronize-v1-v12-0-f51eb635209d@gmail.com>
 <20261121-submit-dw-dma-synchronize-v1-v12-4-f51eb635209d@gmail.com> <awdI59DI_mdEk_Ec@lizhi-Precision-Tower-5810>
In-Reply-To: <awdI59DI_mdEk_Ec@lizhi-Precision-Tower-5810>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 30 Nov 2026 11:10:33 -0700
X-Gm-Features: Aa3M54p8ko_41AEEPauRtyGxW6oasa0p0O6rDDDqP7nFylRUE56GGFqP2SKHkSE
Message-ID: <CADvTj4p9+skDFc8qWWBW1LV5N6NyjPKJ4gE5eYQUTrHb3A2wFw@mail.gmail.com>
Subject: Re: [PATCH v12 4/7] dmaengine: dw: use virt-dma for descriptor and
 callback ownership
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, Dan Williams <djbw@kernel.org>, 
	Serge Semin <fancer.lancer@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	dmaengine@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	Lars-Peter Clausen <lars@metafoo.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 1:45=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:
>
> On Sat, Nov 21, 2026 at 02:03:19PM -0700, James Hilliard wrote:
> > The status getter can invoke a client's completion callback while polli=
ng
> > the hardware. An 8250 RX timeout calls it with the port lock held, and =
the
> > callback takes that same lock. Termination also lacks a synchronization
> > hook to wait for callbacks already detached from the channel's queues.
> >
> > Serge Semin proposed leaving transfer completion to the controller
> > tasklet [1]. Clients such as catpt poll with the controller interrupt
> > masked, so the status getter still needs to process RAW.XFER and
> > advance software-LLP blocks.
> >
> > Use virt-dma for transaction queues, cookie completion and callback
> > delivery. Keep the active transaction and hardware state under vc.lock.
> > Run client callbacks only from the per-channel virt-dma tasklet.
> >
> > An 8250 RX timeout consumes the transfer length minus the reported
> > residue. On a bus error, source reads do not establish how many bytes
> > reached the destination. Credit only whole blocks whose completion the
> > driver observed while advancing a software-linked transfer. For a
> > hardware-linked transfer, treat the whole buffer as unconfirmed.
> >
> > Report the abort and the same residue to result callbacks and status
> > pollers, even after another transfer completes. Reserve the error recor=
d
> > during preparation, when clients can still handle allocation failure.
> > Use the normal virt-dma submission path; neither submission nor fault
> > reporting needs to allocate. Keep only failed cookies after descriptor
> > release, until the cookie is reused or the channel is released.
> >
> > Submit only the first block of each transaction to virt-dma. Its child
> > LLIs remain on the driver's hardware-chain list and are freed together
> > after the callback returns. Keep the controller tasklet for hardware
> > event processing and error recovery.
> >
> > Complete cookies under vc.lock before handing descriptors to the callba=
ck
> > tasklet. Complete terminated cookies in submission order without invoki=
ng
> > their callbacks, so a concurrent termination cannot advance the complet=
ed
> > cookie past an older completion that later moves it backwards. Newly
> > submitted transactions become eligible to start when issue_pending()
> > moves them to the issued queue.
> >
> > Implement device_synchronize with vchan_synchronize(), which drains onl=
y
> > the selected channel's callbacks. DMAengine calls it before releasing
> > channel resources. Exclude the controller tasklet while clearing channe=
l
> > configuration and powering down, and let a pending run return without
> > register access after the last channel has been released.
> >
> > Fixes: 3bfb1d20b547 ("dmaengine: Driver for the Synopsys DesignWare DMA=
 controller")
> > Fixes: 69cea5a00d31 ("dmaengine/dw_dmac: Replace spin_lock* with irqsav=
e variants and enable submission from callback")
> > Fixes: b36f09c3c441 ("dmaengine: Add transfer termination synchronizati=
on support")
> > Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> > Link: https://lore.kernel.org/r/20240911184710.4207-2-fancer.lancer@gma=
il.com [1]
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  drivers/dma/dw/Kconfig |   1 +
> >  drivers/dma/dw/core.c  | 502 +++++++++++++++++++++++++----------------=
--------
> >  drivers/dma/dw/regs.h  |  26 ++-
> >  3 files changed, 273 insertions(+), 256 deletions(-)
> >
> > diff --git a/drivers/dma/dw/Kconfig b/drivers/dma/dw/Kconfig
> > index a9828ddd6d06..444702c4a059 100644
> > --- a/drivers/dma/dw/Kconfig
> > +++ b/drivers/dma/dw/Kconfig
> > @@ -7,6 +7,7 @@
> >  config DW_DMAC_CORE
> >       tristate
> >       select DMA_ENGINE
> > +     select DMA_VIRTUAL_CHANNELS
> >
> >  config DW_DMAC
> >       tristate "Synopsys DesignWare AHB DMA platform driver"
> > diff --git a/drivers/dma/dw/core.c b/drivers/dma/dw/core.c
> > index 3df696e41ff2..d00d0d53f6ba 100644
> > --- a/drivers/dma/dw/core.c
> > +++ b/drivers/dma/dw/core.c
> > @@ -8,6 +8,7 @@
> >   */
> >
> >  #include <linux/bitops.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/delay.h>
> >  #include <linux/dmaengine.h>
> >  #include <linux/dma-mapping.h>
> > @@ -41,35 +42,6 @@
> >
> >  /*--------------------------------------------------------------------=
--*/
> >
> > -static struct dw_desc *dwc_first_active(struct dw_dma_chan *dwc)
> > -{
> > -     return to_dw_desc(dwc->active_list.next);
> > -}
> > -
> > -static dma_cookie_t dwc_tx_submit(struct dma_async_tx_descriptor *tx)
> > -{
> > -     struct dw_desc          *desc =3D txd_to_dw_desc(tx);
> > -     struct dw_dma_chan      *dwc =3D to_dw_dma_chan(tx->chan);
> > -     dma_cookie_t            cookie;
> > -     unsigned long           flags;
> > -
> > -     spin_lock_irqsave(&dwc->vc.lock, flags);
> > -     cookie =3D dma_cookie_assign(tx);
> > -
> > -     /*
> > -      * REVISIT: We should attempt to chain as many descriptors as
> > -      * possible, perhaps even appending to those already submitted
> > -      * for DMA. But this is hard to do in a race-free manner.
> > -      */
> > -
> > -     list_add_tail(&desc->desc_node, &dwc->queue);
> > -     spin_unlock_irqrestore(&dwc->vc.lock, flags);
> > -     dev_vdbg(dmaengine_chan_dev(tx->chan), "%s: queued %u\n",
> > -              __func__, desc->txd.cookie);
> > -
> > -     return cookie;
> > -}
> > -
> >  static struct dw_desc *dwc_desc_get(struct dw_dma_chan *dwc)
> >  {
> >       struct dw_dma *dw =3D to_dw_dma(dwc->vc.chan.device);
> > @@ -80,12 +52,8 @@ static struct dw_desc *dwc_desc_get(struct dw_dma_ch=
an *dwc)
> >       if (!desc)
> >               return NULL;
> >
> > -     dwc->descs_allocated++;
> >       INIT_LIST_HEAD(&desc->tx_list);
> > -     dma_async_tx_descriptor_init(&desc->txd, &dwc->vc.chan);
> > -     desc->txd.tx_submit =3D dwc_tx_submit;
> > -     desc->txd.flags =3D DMA_CTRL_ACK;
> > -     desc->txd.phys =3D phys;
> > +     desc->vd.tx.phys =3D phys;
> >       return desc;
> >  }
> >
> > @@ -97,14 +65,86 @@ static void dwc_desc_put(struct dw_dma_chan *dwc, s=
truct dw_desc *desc)
> >       if (unlikely(!desc))
> >               return;
> >
> > -     list_for_each_entry_safe(child, _next, &desc->tx_list, desc_node)=
 {
> > -             list_del(&child->desc_node);
> > -             dma_pool_free(dw->desc_pool, child, child->txd.phys);
> > -             dwc->descs_allocated--;
> > +     list_for_each_entry_safe(child, _next, &desc->tx_list, vd.node) {
> > +             list_del(&child->vd.node);
> > +             dma_pool_free(dw->desc_pool, child, child->vd.tx.phys);
> >       }
> >
> > -     dma_pool_free(dw->desc_pool, desc, desc->txd.phys);
> > -     dwc->descs_allocated--;
> > +     kfree(desc->error);
> > +     dma_pool_free(dw->desc_pool, desc, desc->vd.tx.phys);
> > +}
> > +
> > +static void dwc_desc_free(struct virt_dma_desc *vd)
> > +{
> > +     struct dw_dma_chan *dwc =3D to_dw_dma_chan(vd->tx.chan);
> > +
> > +     dwc_desc_put(dwc, vd_to_dw_desc(vd));
> > +}
> > +
> > +static struct dma_async_tx_descriptor *
> > +dwc_tx_prep(struct dw_dma_chan *dwc, struct dw_desc *desc, unsigned lo=
ng flags)
> > +{
> > +     if (flags & DMA_CTRL_REUSE)
> > +             goto err;
> > +
> > +     /* Reserve a record now so neither submission nor error completio=
n can fail. */
> > +     desc->error =3D kmalloc_obj(*desc->error, GFP_ATOMIC);
> > +     if (desc->error)
> > +             return vchan_tx_prep(&dwc->vc, &desc->vd, flags);
> > +err:
> > +     dwc_desc_put(dwc, desc);
> > +     return NULL;
> > +}
> > +
> > +static int dwc_error_cmp(const void *key, const struct rb_node *node)
> > +{
> > +     const struct dw_dma_error *error =3D rb_entry(node, struct dw_dma=
_error, node);
> > +
> > +     return *(const dma_cookie_t *)key - error->cookie;
> > +}
> > +
> > +static int dwc_error_cmp_nodes(struct rb_node *a, const struct rb_node=
 *b)
> > +{
> > +     return dwc_error_cmp(&rb_entry(a, struct dw_dma_error, node)->coo=
kie, b);
> > +}
> > +
> > +static void dwc_retire_cookie(struct dw_dma_chan *dwc, struct virt_dma=
_desc *vd)
> > +{
> > +     struct dw_desc *desc =3D vd_to_dw_desc(vd);
> > +     struct dw_dma_error *error =3D desc->error;
> > +     struct rb_node *old;
> > +
> > +     lockdep_assert_held(&dwc->vc.lock);
> > +     /* A numeric cookie may still have an error from before it wrappe=
d. */
> > +     if (vd->tx_result.result =3D=3D DMA_TRANS_ABORTED) {
> > +             error->cookie =3D vd->tx.cookie;
> > +             error->residue =3D vd->tx_result.residue;
> > +             old =3D rb_find_add(&error->node, &dwc->errors, dwc_error=
_cmp_nodes);
> > +             if (!old) {
> > +                     desc->error =3D NULL;
> > +                     return;
> > +             }
> > +             rb_entry(old, struct dw_dma_error, node)->residue =3D err=
or->residue;
> > +     } else {
> > +             old =3D rb_find(&vd->tx.cookie, &dwc->errors, dwc_error_c=
mp);
> > +             if (old) {
> > +                     rb_erase(old, &dwc->errors);
> > +                     kfree(rb_entry(old, struct dw_dma_error, node));
> > +             }
> > +     }
> > +}
> > +
> > +static void dwc_free_errors(struct dw_dma_chan *dwc)
> > +{
> > +     struct dw_dma_error *error, *next;
> > +     struct rb_root errors;
> > +
> > +     scoped_guard(spinlock_irqsave, &dwc->vc.lock) {
> > +             errors =3D dwc->errors;
> > +             dwc->errors =3D RB_ROOT;
> > +     }
> > +     rbtree_postorder_for_each_entry_safe(error, next, &errors, node)
> > +             kfree(error);
> >  }
>
> I can't understand why need rb tree for errors? if error happen, whole
> desc should return error.

The whole transaction does fail. The tree does not determine whether
the descriptor failed; it retains the failed cookie and residue after
virt-dma has completed and freed that descriptor. A later tx_status()
query would otherwise see the completed cookie and report DMA_COMPLETE,
even though the transfer aborted.

More than one failed cookie can remain queryable after newer transfers
complete. The tree provides per-cookie lookup for those records; a
different per-cookie container could serve the same purpose.

>
> Frank
