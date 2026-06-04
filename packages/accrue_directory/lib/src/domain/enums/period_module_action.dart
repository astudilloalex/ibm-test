enum PeriodModuleAction implements Comparable<PeriodModuleAction> {
  create('CREATE'),
  reactivate('REACTIVATE'),
  update('UPDATE'),
  lock('LOCK'),
  unlock('UNLOCK'),
  adjustment('ADJUSTMENT'),
  close('CLOSE'),
  reopen('REOPEN');

  const PeriodModuleAction(this.name);
  final String name;

  @override
  int compareTo(PeriodModuleAction other) {
    return name.compareTo(other.name);
  }
}
