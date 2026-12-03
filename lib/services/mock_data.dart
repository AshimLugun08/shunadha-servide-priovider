import '../models/app_models.dart';
import '../models/partner.dart';

/// Curated dummy dataset with high-resolution service, issue, KYC & avatar photos.
abstract final class MockData {
  // ── Curated Unsplash image URLs ────────────────────────────────────────
  static const String partnerAvatar =
      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=300&q=80';

  static const String avatarPriya =
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=240&q=80';
  static const String avatarAmit =
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=240&q=80';
  static const String avatarNeha =
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=240&q=80';
  static const String avatarVikram =
      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=240&q=80';
  static const String avatarSneha =
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=240&q=80';
  static const String avatarRohan =
      'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=240&q=80';

  static const String imgAcService =
      'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?auto=format&fit=crop&w=900&q=80';
  static const String imgAcRepair2 =
      'https://images.unsplash.com/photo-1581092921461-eab62e97a780?auto=format&fit=crop&w=900&q=80';
  static const String imgSalonBeauty =
      'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=900&q=80';
  static const String imgFacialSpa =
      'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?auto=format&fit=crop&w=900&q=80';
  static const String imgElectrician =
      'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?auto=format&fit=crop&w=900&q=80';
  static const String imgPlumbing =
      'https://images.unsplash.com/photo-1585704032915-c3400ca199e7?auto=format&fit=crop&w=900&q=80';
  static const String imgHomeCleaning =
      'https://images.unsplash.com/photo-1581578731548-c64695cc6952?auto=format&fit=crop&w=900&q=80';
  static const String imgCarpentry =
      'https://images.unsplash.com/photo-1504148455328-c376907d081c?auto=format&fit=crop&w=900&q=80';
  static const String imgIdCard =
      'https://images.unsplash.com/photo-1554224155-6726b3ff858f?auto=format&fit=crop&w=700&q=80';
  static const String imgCertificate =
      'https://images.unsplash.com/photo-1450101499163-c8848c66ca85?auto=format&fit=crop&w=700&q=80';

  static const List<(String label, String url)> presetServiceCovers = [
    ('AC & Cooling', imgAcService),
    ('Salon & Bridal', imgSalonBeauty),
    ('Electrical', imgElectrician),
    ('Plumbing', imgPlumbing),
    ('Deep Cleaning', imgHomeCleaning),
    ('Carpentry', imgCarpentry),
  ];

  static const Partner demoPartner = Partner(
    id: 'PP-10234',
    name: 'Rahul Verma',
    phone: '9876543210',
    trade: 'AC, Electrical & Home Care',
    locality: 'Morabadi',
    city: 'Ranchi',
    businessName: 'CoolFix & HomePro Studio',
    avatarUrl: partnerAvatar,
    isOnline: true,
    kycStatus: KycStatus.verified,
    serviceRadiusKm: 12,
    rating: 4.9,
  );

  static const DashboardStats stats = DashboardStats(
    totalBidsPlaced: 48,
    activeJobs: 3,
    wonContracts: 19,
    winRatePercent: 39.6,
  );

  static List<LeadOpportunity> initialLeads() {
    final now = DateTime.now();
    return [
      LeadOpportunity(
        id: 'LD-901',
        title: '2 Split ACs Foam-Jet Service & Gas Top-Up',
        tradeCategory: 'AC Repair',
        customerName: 'Amit Sharma',
        customerAvatarUrl: avatarAmit,
        coverImageUrl: imgAcService,
        attachmentUrls: const [imgAcService, imgAcRepair2],
        locality: 'Morabadi',
        city: 'Ranchi',
        distanceKm: 1.8,
        minBudget: 2500,
        maxBudget: 3500,
        postedAt: now.subtract(const Duration(minutes: 12)),
        bidsCount: 3,
        isUrgent: true,
        requirementNote:
            'Both 1.5T LG inverter units in bedroom and hall are cooling slowly and dripping water from indoor unit. Need jet wash + R32 pressure check today.',
        scopeItems: const [
          '2× 1.5 Ton Split AC Foam Jet Cleaning',
          'Drain tray & pipe pressure flush',
          'R32 refrigerant top-up if PSI is low',
        ],
      ),
      LeadOpportunity(
        id: 'LD-902',
        title: 'Bridal HD Airbrush Makeup + Draping (2 Guests)',
        tradeCategory: 'Salon & Beauty',
        customerName: 'Priya Sinha',
        customerAvatarUrl: avatarPriya,
        coverImageUrl: imgSalonBeauty,
        attachmentUrls: const [imgSalonBeauty, imgFacialSpa],
        locality: 'Lalpur',
        city: 'Ranchi',
        distanceKm: 3.4,
        minBudget: 8500,
        maxBudget: 12000,
        postedAt: now.subtract(const Duration(minutes: 28)),
        bidsCount: 5,
        isUrgent: true,
        requirementNote:
            'Evening reception at 6 PM. Need waterproof HD makeup with MAC/Huda mono-pack products, hairstyling with floral buns, and saree draping.',
        scopeItems: const [
          '1× Bridal HD Airbrush Makeup',
          '2× Party Makeup for family members',
          '100% sealed single-use skin prep kit',
        ],
      ),
      LeadOpportunity(
        id: 'LD-903',
        title: '3BHK Distribution Board MCB Upgrade & Inverter Wiring',
        tradeCategory: 'Electrician',
        customerName: 'Vikram Singhania',
        customerAvatarUrl: avatarVikram,
        coverImageUrl: imgElectrician,
        attachmentUrls: const [imgElectrician],
        locality: 'Kanke Road',
        city: 'Ranchi',
        distanceKm: 4.6,
        minBudget: 1800,
        maxBudget: 2600,
        postedAt: now.subtract(const Duration(hours: 1, minutes: 15)),
        bidsCount: 2,
        requirementNote:
            'Main Havells RCCB trips whenever geyser and microwave run together. Also want dedicated inverter backup line wired to study room.',
        scopeItems: const [
          'Load balancing & 63A RCCB replacement',
          'Single-wire inverter loop for 4 points',
          'Earthing voltage inspection',
        ],
      ),
      LeadOpportunity(
        id: 'LD-904',
        title: 'Full 3BHK Kitchen + Sofa Deep Sanitization',
        tradeCategory: 'Cleaning',
        customerName: 'Neha Agarwal',
        customerAvatarUrl: avatarNeha,
        coverImageUrl: imgHomeCleaning,
        attachmentUrls: const [imgHomeCleaning],
        locality: 'Bariatu',
        city: 'Ranchi',
        distanceKm: 5.9,
        minBudget: 3200,
        maxBudget: 4500,
        postedAt: now.subtract(const Duration(hours: 2, minutes: 40)),
        bidsCount: 6,
        requirementNote:
            'Post-renovation deep cleaning including chimney degreasing, 7-seater fabric sofa shampooing, and 3 bathroom descaling.',
        scopeItems: const [
          '7-seater wet vacuum sofa shampoo',
          'Modular kitchen oil & chimney degreasing',
          '3× Washroom machine scrubbing',
        ],
      ),
      LeadOpportunity(
        id: 'LD-905',
        title: 'Concealed Bathroom Diverter Leakage & Basin Mixer',
        tradeCategory: 'Plumber',
        customerName: 'Rohan Mehta',
        customerAvatarUrl: avatarRohan,
        coverImageUrl: imgPlumbing,
        attachmentUrls: const [imgPlumbing],
        locality: 'Doranda',
        city: 'Ranchi',
        distanceKm: 7.2,
        minBudget: 1200,
        maxBudget: 2000,
        postedAt: now.subtract(const Duration(hours: 4)),
        bidsCount: 4,
        requirementNote:
            'Jaquar concealed shower diverter cartridge needs replacement and master washbasin hot/cold mixer hose has minor seepage.',
        scopeItems: const [
          'Diverter cartridge replacement',
          'Braided mixer hose installation',
          'Leak test under pressure',
        ],
        myBidAmount: 1550,
        myBidPitch: 'Genuine Jaquar spare specialist. Can reach in 45 mins with tools.',
      ),
      LeadOpportunity(
        id: 'LD-906',
        title: 'Modular Wardrobe Sliding Track & Soft-Close Hinges',
        tradeCategory: 'Carpentry',
        customerName: 'Sneha Chatterjee',
        customerAvatarUrl: avatarSneha,
        coverImageUrl: imgCarpentry,
        attachmentUrls: const [imgCarpentry],
        locality: 'Ashok Nagar',
        city: 'Ranchi',
        distanceKm: 8.5,
        minBudget: 1500,
        maxBudget: 2400,
        postedAt: now.subtract(const Duration(hours: 6)),
        bidsCount: 1,
        requirementNote:
            'Master bedroom sliding wardrobe door jumped off bottom roller track, plus 4 kitchen Hettich hydraulic hinges need replacement.',
        scopeItems: const [
          'Heavy-duty bottom roller alignment',
          '4× Soft-close hydraulic hinge fitting',
        ],
      ),
    ];
  }

  static List<QuickServiceItem> initialServices() => const [
        QuickServiceItem(
          id: 'SV-101',
          title: 'Foam-Jet Split AC Deep Service',
          category: 'AC Repair',
          coverImageUrl: imgAcService,
          basePrice: 699,
          durationMinutes: 60,
          deliveryMode: DeliveryMode.homeVisit,
          isMonoPackSealed: true,
          locality: 'Morabadi, Ranchi',
          radiusKm: 12,
          bookingsCount: 142,
          rating: 4.9,
          packages: [
            ServicePackageTier(
              name: 'Single AC Express Jet Wash',
              price: 699,
              durationMinutes: 50,
              description: '2x deeper coil cleaning with waterproof jacket & drain flush.',
            ),
            ServicePackageTier(
              name: 'Twin AC Combo Saver',
              price: 1299,
              durationMinutes: 95,
              description: 'Foam-jet service for 2 Split ACs + gas PSI & ampere check.',
            ),
            ServicePackageTier(
              name: 'Complete Cooling Overhaul + Gas Top-Up',
              price: 2499,
              durationMinutes: 120,
              description: 'Deep jet wash + up to 250g R32/R410A eco refrigerant recharge.',
            ),
          ],
          inclusions: [
            'High-pressure foam-jet indoor coil wash',
            'Outdoor condenser jet spray',
            'Spill-proof AC service bag',
            '30-day service warranty',
          ],
          exclusions: [
            'Spare parts / PCB repair cost',
            'Masonry or core cutting work',
          ],
        ),
        QuickServiceItem(
          id: 'SV-102',
          title: 'Korean Glass-Skin Hydra Facial & Detan',
          category: 'Salon & Beauty',
          coverImageUrl: imgFacialSpa,
          basePrice: 1499,
          durationMinutes: 75,
          deliveryMode: DeliveryMode.both,
          isMonoPackSealed: true,
          locality: 'Lalpur & Morabadi',
          radiusKm: 10,
          bookingsCount: 89,
          rating: 4.95,
          packages: [
            ServicePackageTier(
              name: 'Express O3+ Glow Facial',
              price: 1499,
              durationMinutes: 60,
              description: '8-step single-dose mono-pack facial + neck detan.',
            ),
            ServicePackageTier(
              name: 'Royal Bridal Glass-Skin Ritual',
              price: 3299,
              durationMinutes: 120,
              description: 'Korean hydra serum infusion + full arms Rica wax + threading.',
            ),
          ],
          inclusions: [
            '100% sealed single-use mono-pack kit opened in front of client',
            'Disposable bedsheet, headband & gown',
            'LED photon therapy massage',
          ],
          exclusions: [
            'Dermatology prescription peels',
          ],
        ),
        QuickServiceItem(
          id: 'SV-103',
          title: 'Smart MCB, Earthing & Inverter Health Check',
          category: 'Electrician',
          coverImageUrl: imgElectrician,
          basePrice: 499,
          durationMinutes: 45,
          deliveryMode: DeliveryMode.homeVisit,
          isMonoPackSealed: false,
          locality: 'Morabadi, Ranchi',
          radiusKm: 15,
          bookingsCount: 64,
          rating: 4.8,
          packages: [
            ServicePackageTier(
              name: 'Standard Safety Audit (Up to 2BHK)',
              price: 499,
              durationMinutes: 45,
              description: 'Thermal DB check, earthing leakage test & 2 switch repairs.',
            ),
            ServicePackageTier(
              name: '3BHK/Villa Full Load Balancing + Inverter Tune',
              price: 1199,
              durationMinutes: 90,
              description: 'Phase load distribution, battery distilled water & terminal coat.',
            ),
          ],
          inclusions: [
            'Digital clamp-meter load inspection',
            'Inverter battery gravity & voltage check',
            'Minor loose contact tightening',
          ],
          exclusions: [
            'New MCB / wire material cost (billed on MRP)',
          ],
        ),
        QuickServiceItem(
          id: 'SV-104',
          title: 'Eco-Steam Sofa & Kitchen Deep Cleaning',
          category: 'Cleaning',
          coverImageUrl: imgHomeCleaning,
          basePrice: 1299,
          durationMinutes: 120,
          deliveryMode: DeliveryMode.homeVisit,
          isMonoPackSealed: true,
          locality: 'Ranchi City',
          radiusKm: 14,
          bookingsCount: 51,
          rating: 4.85,
          isActive: false,
          packages: [
            ServicePackageTier(
              name: '5-Seater Sofa Wet Shampoo + Steam',
              price: 1299,
              durationMinutes: 90,
              description: 'Injection-extraction shampooing + stain treatment.',
            ),
            ServicePackageTier(
              name: 'Modular Kitchen + Chimney Degrease',
              price: 1999,
              durationMinutes: 150,
              description: 'Food-safe sealed degreaser packs for cabinets, tiles & chimney.',
            ),
          ],
          inclusions: [
            'Sealed biodegradable chemical sachets',
            'Industrial wet & dry vacuum extraction',
          ],
          exclusions: [
            'Heavy furniture shifting outside rooms',
          ],
        ),
      ];

  static List<ServiceJob> initialJobs() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return [
      ServiceJob(
        id: 'JB-501',
        bookingCode: '#PP-88412',
        customerName: 'Priya Sinha',
        customerPhone: '+919835011223',
        customerAvatarUrl: avatarPriya,
        serviceTitle: 'Twin Split AC Foam-Jet Service',
        packageName: 'Twin AC Combo Saver',
        serviceImageUrl: imgAcService,
        address: 'Flat 402, Green View Residency, Morabadi, Ranchi',
        distanceKm: 1.4,
        lat: 23.3932,
        lng: 85.3350,
        scheduledAt: today.add(const Duration(hours: 11, minutes: 30)),
        amount: 1299,
        status: JobLifecycleStatus.inProgress,
        startOtp: '4821',
        completionOtp: '9304',
        beforePhotoUrl: imgAcRepair2,
      ),
      ServiceJob(
        id: 'JB-502',
        bookingCode: '#PP-88419',
        customerName: 'Amit Sharma',
        customerPhone: '+919431188990',
        customerAvatarUrl: avatarAmit,
        serviceTitle: 'Smart MCB & Inverter Health Check',
        packageName: '3BHK Full Load Balancing',
        serviceImageUrl: imgElectrician,
        address: 'H.No 18, Tagore Hill Road, Morabadi, Ranchi',
        distanceKm: 2.3,
        lat: 23.4010,
        lng: 85.3391,
        scheduledAt: today.add(const Duration(hours: 15, minutes: 0)),
        amount: 1199,
        status: JobLifecycleStatus.scheduled,
        startOtp: '5512',
        completionOtp: '7740',
      ),
      ServiceJob(
        id: 'JB-503',
        bookingCode: '#PP-88390',
        customerName: 'Sneha Chatterjee',
        customerPhone: '+919934512345',
        customerAvatarUrl: avatarSneha,
        serviceTitle: 'Korean Glass-Skin Hydra Facial',
        packageName: 'Royal Bridal Glass-Skin Ritual',
        serviceImageUrl: imgFacialSpa,
        address: 'B-12, Circular Road, Lalpur, Ranchi',
        distanceKm: 3.1,
        lat: 23.3745,
        lng: 85.3368,
        scheduledAt: today.add(const Duration(hours: 9, minutes: 0)),
        amount: 3299,
        status: JobLifecycleStatus.completed,
        startOtp: '1190',
        completionOtp: '6621',
        beforePhotoUrl: imgSalonBeauty,
        afterPhotoUrl: imgFacialSpa,
      ),
      ServiceJob(
        id: 'JB-504',
        bookingCode: '#PP-88445',
        customerName: 'Vikram Singhania',
        customerPhone: '+919801234567',
        customerAvatarUrl: avatarVikram,
        serviceTitle: 'Complete Cooling Overhaul + Gas Top-Up',
        packageName: 'Complete Cooling Overhaul',
        serviceImageUrl: imgAcService,
        address: 'Villa 7, Lakefront Enclave, Kanke Road, Ranchi',
        distanceKm: 4.8,
        lat: 23.4120,
        lng: 85.3180,
        scheduledAt: today.add(const Duration(days: 1, hours: 10, minutes: 30)),
        amount: 2499,
        status: JobLifecycleStatus.scheduled,
        startOtp: '3094',
        completionOtp: '8812',
      ),
      ServiceJob(
        id: 'JB-505',
        bookingCode: '#PP-88462',
        customerName: 'Neha Agarwal',
        customerPhone: '+919123498765',
        customerAvatarUrl: avatarNeha,
        serviceTitle: 'Eco-Steam Sofa & Kitchen Deep Cleaning',
        packageName: 'Modular Kitchen + Chimney Degrease',
        serviceImageUrl: imgHomeCleaning,
        address: '204, Orchid Heights, Bariatu Road, Ranchi',
        distanceKm: 5.5,
        lat: 23.3965,
        lng: 85.3522,
        scheduledAt: today.add(const Duration(days: 2, hours: 13, minutes: 0)),
        amount: 1999,
        status: JobLifecycleStatus.scheduled,
        startOtp: '6420',
        completionOtp: '1985',
      ),
      ServiceJob(
        id: 'JB-506',
        bookingCode: '#PP-88341',
        customerName: 'Rohan Mehta',
        customerPhone: '+919771122334',
        customerAvatarUrl: avatarRohan,
        serviceTitle: 'Concealed Bathroom Diverter Repair',
        packageName: 'Custom Bid Contract',
        serviceImageUrl: imgPlumbing,
        address: 'A-9, Mecon Colony, Doranda, Ranchi',
        distanceKm: 6.8,
        lat: 23.3412,
        lng: 85.3240,
        scheduledAt: today.subtract(const Duration(days: 1)).add(const Duration(hours: 16)),
        amount: 1550,
        status: JobLifecycleStatus.completed,
        startOtp: '2201',
        completionOtp: '4498',
        beforePhotoUrl: imgPlumbing,
        afterPhotoUrl: imgHomeCleaning,
      ),
    ];
  }

  static const BankAccountDetails initialBank = BankAccountDetails(
    bankName: 'HDFC Bank',
    accountHolder: 'Rahul Kumar Verma',
    accountNumber: '501004826184',
    ifscCode: 'HDFC0001248',
    upiId: 'rahul.coolfix@okhdfcbank',
    isVerified: true,
  );

  static List<WalletTransaction> initialTransactions() {
    final now = DateTime.now();
    return [
      WalletTransaction(
        id: 'TX-701',
        referenceNo: 'UTR9283746150',
        bookingId: '#PP-88390',
        title: 'Job Payout • Royal Bridal Glass-Skin Ritual',
        subtitle: 'Customer: Sneha Chatterjee',
        timestamp: now.subtract(const Duration(hours: 2, minutes: 10)),
        amount: 2969,
        type: LedgerType.credit,
        statusLabel: 'Credited',
      ),
      WalletTransaction(
        id: 'TX-702',
        referenceNo: 'IMPS884120934',
        title: 'Instant Bank Settlement • HDFC ****6184',
        subtitle: 'Zero-fee partner payout',
        timestamp: now.subtract(const Duration(days: 1, hours: 3)),
        amount: 8500,
        type: LedgerType.debit,
        statusLabel: 'Completed',
      ),
      WalletTransaction(
        id: 'TX-703',
        referenceNo: 'UTR9283711902',
        bookingId: '#PP-88341',
        title: 'Job Payout • Concealed Diverter Repair',
        subtitle: 'Customer: Rohan Mehta',
        timestamp: now.subtract(const Duration(days: 1, hours: 6)),
        amount: 1395,
        type: LedgerType.credit,
        statusLabel: 'Credited',
      ),
      WalletTransaction(
        id: 'TX-704',
        referenceNo: 'UTR9283654418',
        bookingId: '#PP-88299',
        title: 'Job Payout • 2× Split AC Foam-Jet + Gas',
        subtitle: 'Customer: Dr. Rajesh Prasad',
        timestamp: now.subtract(const Duration(days: 2, hours: 5)),
        amount: 2249,
        type: LedgerType.credit,
        statusLabel: 'Credited',
      ),
      WalletTransaction(
        id: 'TX-705',
        referenceNo: 'IMPS883904112',
        title: 'Instant Bank Settlement • HDFC ****6184',
        subtitle: 'NEFT / IMPS transfer',
        timestamp: now.subtract(const Duration(days: 4, hours: 1)),
        amount: 12000,
        type: LedgerType.debit,
        statusLabel: 'Completed',
      ),
      WalletTransaction(
        id: 'TX-706',
        referenceNo: 'BON-WEEK47',
        title: '5-Star Partner Streak Bonus',
        subtitle: '10 consecutive 5★ ratings reward',
        timestamp: now.subtract(const Duration(days: 5, hours: 8)),
        amount: 500,
        type: LedgerType.credit,
        statusLabel: 'Credited',
      ),
    ];
  }

  static List<KycDocumentItem> initialKycDocs() => const [
        KycDocumentItem(
          id: 'KYC-1',
          title: 'Government ID (Aadhaar / PAN)',
          subtitle: 'UIDAI Aadhaar • Masked XXXX-XXXX-4918',
          docNumber: 'XXXX-XXXX-4918',
          previewImageUrl: imgIdCard,
          status: 'Verified',
        ),
        KycDocumentItem(
          id: 'KYC-2',
          title: 'Operating Address & Trade License',
          subtitle: 'Shop Establishment Cert • Ranchi Municipal',
          docNumber: 'RMC-TRD-2025-8821',
          previewImageUrl: imgCertificate,
          status: 'Verified',
        ),
        KycDocumentItem(
          id: 'KYC-3',
          title: 'Live Partner Selfie Verification',
          subtitle: 'Face match with Government ID (99.2%)',
          docNumber: 'SELFIE-MATCH-OK',
          previewImageUrl: partnerAvatar,
          status: 'Verified',
        ),
      ];
}
