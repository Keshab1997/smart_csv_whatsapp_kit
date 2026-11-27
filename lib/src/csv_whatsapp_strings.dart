class CsvWhatsAppStrings {
  final String exportCsvTitle;
  final String exportCsvSubtitle;
  final String sendWhatsAppButton;
  final String copyMessageButton;
  final String messageCopiedToast;
  final String previewSheetTitle;

  const CsvWhatsAppStrings({
    this.exportCsvTitle = 'Export Excel / CSV',
    this.exportCsvSubtitle = 'Bangla-safe UTF-8 CSV ready for Excel & Sheets',
    this.sendWhatsAppButton = 'Send on WhatsApp',
    this.copyMessageButton = 'Copy Message',
    this.messageCopiedToast = 'Message copied',
    this.previewSheetTitle = 'WhatsApp Message Preview',
  });

  const CsvWhatsAppStrings.bn({
    this.exportCsvTitle = 'Excel / CSV এক্সপোর্ট করুন',
    this.exportCsvSubtitle = 'বাংলা অক্ষর ঠিক রেখে Excel ও Google Sheets ফাইল',
    this.sendWhatsAppButton = 'WhatsApp-এ পাঠান',
    this.copyMessageButton = 'মেসেজ কপি করুন',
    this.messageCopiedToast = 'মেসেজ কপি হয়েছে',
    this.previewSheetTitle = 'WhatsApp মেসেজ প্রিভিউ',
  });
}
