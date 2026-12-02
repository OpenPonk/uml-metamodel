"
Unit tests verifying concrete-to-concrete subsetting, polymorphic subset dispatch, diff-based replacement, non-navigable links, STON compatibility, and single-owner composite auto-detachment across UML link helpers.
"
Class {
	#name : 'OPUMLSubsettingAndCompositeLinksTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-UML-Meta-Tests-Models',
	#package : 'OpenPonk-UML-Meta-Tests',
	#tag : 'Models'
}

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testAddPreservesIndexWhenAlreadyInSuperset [

	| association ownerClass firstEnd secondEnd |
	association := OPUMLTestAssociation new.
	ownerClass := OPUMLTestAssociation new.
	firstEnd := OPUMLTestProperty new.
	secondEnd := OPUMLTestProperty new.
	firstEnd owningClass: ownerClass.
	association memberEnds
		add: firstEnd;
		add: secondEnd.
	self assert: association memberEnds asArray equals: {
			firstEnd.
			secondEnd }.
	firstEnd owningAssociation: association.
	self assert: association memberEnds asArray equals: {
			firstEnd.
			secondEnd }.
	self assert: association ownedEnds asArray equals: { firstEnd }.
	self assertEmpty: ownerClass ownedAttributes.
	self assert: firstEnd owningClass equals: nil.
	self assert: firstEnd owningAssociation identicalTo: association.
	self assert: firstEnd association identicalTo: association.
	self assert: firstEnd compositeOwner identicalTo: association.
	self assert: firstEnd compositeOwnerProperty equals: #ownedEnds.
	firstEnd owningClass: ownerClass.
	self assert: association memberEnds asArray equals: {
			firstEnd.
			secondEnd }.
	self assertEmpty: association ownedEnds.
	self assert: ownerClass ownedAttributes asArray equals: { firstEnd }.
	self assert: firstEnd owningAssociation equals: nil.
	self assert: firstEnd association identicalTo: association.
	self assert: firstEnd compositeOwner identicalTo: ownerClass.
	self assert: firstEnd compositeOwnerProperty equals: #ownedAttributes
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testAsymmetricRemovalAndMultiLevelSubsetCascade [

	| association end |
	association := OPUMLTestAssociation new.
	end := OPUMLTestProperty new.
	association navigableOwnedEnds add: end.
	self assert: association navigableOwnedEnds asArray equals: { end }.
	self assert: association ownedEnds asArray equals: { end }.
	self assert: association memberEnds asArray equals: { end }.
	self assert: end owningAssociation identicalTo: association.
	self assert: end association identicalTo: association.
	self assert: end compositeOwner identicalTo: association.
	self assert: end compositeOwnerProperty equals: #ownedEnds.
	self assert: end compositeOwnerIsNamespaceMember description: 'ownedEnds must mark end as namespace member'.

	association navigableOwnedEnds remove: end.
	self assertEmpty: association navigableOwnedEnds.
	self assert: association ownedEnds asArray equals: { end }.
	self assert: association memberEnds asArray equals: { end }.
	self assert: end compositeOwner identicalTo: association.

	association navigableOwnedEnds add: end.
	association ownedEnds remove: end.
	self assertEmpty: association navigableOwnedEnds.
	self assertEmpty: association ownedEnds.
	self assert: association memberEnds asArray equals: { end }.
	self assert: end owningAssociation equals: nil.
	self assert: end association identicalTo: association.
	self assert: end compositeOwner equals: nil.

	association navigableOwnedEnds add: end.
	association memberEnds remove: end.
	self assertEmpty: association memberEnds.
	self assertEmpty: association ownedEnds.
	self assertEmpty: association navigableOwnedEnds.
	self assert: end owningAssociation equals: nil.
	self assert: end association equals: nil.
	self assert: end compositeOwner equals: nil
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testCompositeAutoDetachAcrossOwners [

	| package1 package2 property1 property2 operation1 operation2 element |
	package1 := OPUMLTestContainer new.
	package2 := OPUMLTestContainer new.
	property1 := OPUMLTestProperty new.
	property2 := OPUMLTestProperty new.
	operation1 := OPUMLTestContainer new.
	operation2 := OPUMLTestContainer new.
	element := OPUMLTestCompositeElement new.

	package1 packagedElements add: element.
	self assert: element compositeOwner identicalTo: package1.
	self assert: element compositeOwnerIsNamespaceMember description: 'packagedElements is a namespace-member slot'.

	package2 packagedElements add: element.
	self assertEmpty: package1 packagedElements.
	self assert: package2 packagedElements asArray equals: { element }.
	self assert: element compositeOwner identicalTo: package2.

	property1 lowerValue: element.
	self assertEmpty: package2 packagedElements.
	self assert: property1 lowerValue identicalTo: element.
	self assert: element compositeOwner identicalTo: property1.
	self assert: element compositeOwnerProperty equals: #lowerValue:.
	self deny: element compositeOwnerIsNamespaceMember description: 'lowerValue is not a namespace-member slot'.

	property2 upperValue: element.
	self assert: property1 lowerValue equals: nil.
	self assert: property2 upperValue identicalTo: element.
	self assert: element compositeOwner identicalTo: property2.
	self assert: element compositeOwnerProperty equals: #upperValue:.

	operation1 bodyCondition: element.
	self assert: property2 upperValue equals: nil.
	self assert: operation1 bodyCondition identicalTo: element.
	self assert: operation1 ownedRules asArray equals: { element }.
	self assert: element compositeOwner identicalTo: operation1.
	self assert: element compositeOwnerProperty equals: #ownedRules.
	self assert: element compositeOwnerIsNamespaceMember description: 'ownedRules is a namespace-member slot'.

	operation2 bodyCondition: element.
	self assertEmpty: operation1 ownedRules.
	self assert: operation1 bodyCondition equals: nil.
	self assert: operation2 ownedRules asArray equals: { element }.
	self assert: operation2 bodyCondition identicalTo: element.
	self assert: element compositeOwner identicalTo: operation2.
	self assert: element compositeOwnerProperty equals: #ownedRules
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testCompositeAutoDetachDisjointSlotsOnSameOwner [

	| associationClass end value |
	associationClass := OPUMLTestAssociation new.
	end := OPUMLTestProperty new.
	associationClass ownedAttributes add: end.
	associationClass memberEnds add: end.
	self assert: associationClass ownedAttributes asArray equals: { end }.
	self assert: end compositeOwner identicalTo: associationClass.
	self assert: end compositeOwnerProperty equals: #ownedAttributes.

	associationClass ownedEnds add: end.
	self assertEmpty: associationClass ownedAttributes.
	self assert: end owningClass equals: nil.
	self assert: associationClass ownedEnds asArray equals: { end }.
	self assert: associationClass memberEnds asArray equals: { end }.
	self assert: end owningAssociation identicalTo: associationClass.
	self assert: end association identicalTo: associationClass.
	self assert: end compositeOwner identicalTo: associationClass.
	self assert: end compositeOwnerProperty equals: #ownedEnds.

	value := OPUMLTestCompositeElement new.
	end lowerValue: value.
	self assert: end lowerValue identicalTo: value.
	self assert: value compositeOwner identicalTo: end.
	self assert: value compositeOwnerProperty equals: #lowerValue:.
	end upperValue: value.
	self assert: end lowerValue equals: nil.
	self assert: end upperValue identicalTo: value.
	self assert: value compositeOwner identicalTo: end.
	self assert: value compositeOwnerProperty equals: #upperValue:
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testCompositeSameOwnerSupersetUpgradeAndDiamondSharedSubset [

	| container rule activity structuredNode |
	container := OPUMLTestContainer new.
	rule := OPUMLTestCompositeElement new.
	container ownedRules add: rule.
	container bodyCondition: rule.
	container preconditions add: rule.
	self assert: container ownedRules asArray equals: { rule }.
	self assert: container bodyCondition identicalTo: rule.
	self assert: container preconditions asArray equals: { rule }.
	self assert: rule compositeOwner identicalTo: container.
	self assert: rule compositeOwnerProperty equals: #ownedRules.

	"Upgrading an existing narrower subset owner property to its broader superset keeps the subset without detaching"
	container := OPUMLTestContainer new.
	rule := OPUMLTestCompositeElement new.
	rule basicSetCompositeOwner: container property: #bodyCondition: isNamespaceMember: false.
	container instVarNamed: #bodyCondition put: rule.
	container ownedRules add: rule.
	self assert: container bodyCondition identicalTo: rule.
	self assert: container ownedRules asArray equals: { rule }.
	self assert: rule compositeOwner identicalTo: container.
	self assert: rule compositeOwnerProperty equals: #ownedRules.
	self
		assert: rule compositeOwnerIsNamespaceMember
		description: 'Upgrading to a namespace-member superset must mark child as namespace member'.

	"Activity-style diamond: structuredNodes subsets both groups and nodes without spurious detachment"
	activity := OPUMLTestContainer new.
	structuredNode := OPUMLTestCompositeElement new.
	activity structuredNodes add: structuredNode.
	self assert: activity structuredNodes asArray equals: { structuredNode }.
	self assert: activity groups asArray equals: { structuredNode }.
	self assert: activity nodes asArray equals: { structuredNode }.
	self assert: structuredNode compositeOwner identicalTo: activity.
	self assert: structuredNode compositeOwnerProperty equals: #groups.

	"Single-valued slot membership check via OPUMLLinkSupport"
	self
		assert: (OPUMLLinkSupport owner: container slot: #bodyCondition: includes: rule)
		description: 'Single-valued slot lookup must report membership when slot holds child'
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testManyToManySubsettingClientsAndClientDependencies [

	| classifier realization |
	classifier := OPUMLTestContainer new.
	realization := OPUMLTestContainer new.
	classifier interfaceRealizations add: realization.
	self assert: classifier interfaceRealizations asArray equals: { realization }.
	self assert: classifier clientDependencies asArray equals: { realization }.
	self assert: realization implementingClassifier identicalTo: classifier.
	self assert: realization clients asArray equals: { classifier }.
	self assert: realization compositeOwner identicalTo: classifier.
	self assert: realization compositeOwnerProperty equals: #interfaceRealizations.

	realization clients remove: classifier.
	self assertEmpty: realization clients.
	self assertEmpty: classifier clientDependencies.
	self assert: realization implementingClassifier equals: nil.
	self assertEmpty: classifier interfaceRealizations.
	self assert: realization compositeOwner equals: nil.

	realization implementingClassifier: classifier.
	self assert: classifier interfaceRealizations asArray equals: { realization }.
	self assert: classifier clientDependencies asArray equals: { realization }.
	self assert: realization clients asArray equals: { classifier }.
	self assert: realization compositeOwner identicalTo: classifier.

	classifier clientDependencies remove: realization.
	self assertEmpty: classifier clientDependencies.
	self assertEmpty: realization clients.
	self assertEmpty: classifier interfaceRealizations.
	self assert: realization implementingClassifier equals: nil.
	self assert: realization compositeOwner equals: nil
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testMultiLevelCompositeSubsetChainPreConditionGuardOwnedRules [

	| transition rule1 rule2 |
	transition := OPUMLTestContainer new.
	rule1 := OPUMLTestCompositeElement new.
	rule2 := OPUMLTestCompositeElement new.
	transition preCondition: rule1.
	self assert: transition preCondition identicalTo: rule1.
	self assert: transition guard identicalTo: rule1.
	self assert: transition ownedRules asArray equals: { rule1 }.
	self assert: rule1 compositeOwner identicalTo: transition.
	self assert: rule1 compositeOwnerProperty equals: #ownedRules.

	transition guard: rule2.
	self assert: transition guard identicalTo: rule2.
	self assert: transition preCondition equals: nil.
	self assert: transition ownedRules asArray equals: {
			rule1.
			rule2 }.
	self assert: rule1 compositeOwner identicalTo: transition.
	self assert: rule2 compositeOwner identicalTo: transition.

	transition ownedRules remove: rule2.
	self assert: transition guard equals: nil.
	self assert: transition ownedRules asArray equals: { rule1 }.
	self assert: rule2 compositeOwner equals: nil.

	transition preCondition: rule1.
	transition ownedRules remove: rule1.
	self assertEmpty: transition ownedRules.
	self assert: transition guard equals: nil.
	self assert: transition preCondition equals: nil.
	self assert: rule1 compositeOwner equals: nil
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testNonCompositeToOneSubsetOfCompositeSuperset [

	| classifier behavior |
	classifier := OPUMLTestContainer new.
	behavior := OPUMLTestCompositeElement new.
	classifier classifierBehavior: behavior.
	self assert: classifier classifierBehavior identicalTo: behavior.
	self assert: classifier ownedRules asArray equals: { behavior }.
	self assert: behavior compositeOwner identicalTo: classifier.
	self assert: behavior compositeOwnerProperty equals: #ownedRules.

	classifier classifierBehavior: nil.
	self assert: classifier classifierBehavior equals: nil.
	self assert: classifier ownedRules asArray equals: { behavior }.
	self assert: behavior compositeOwner identicalTo: classifier.

	classifier classifierBehavior: behavior.
	classifier ownedRules remove: behavior.
	self assertEmpty: classifier ownedRules.
	self assert: classifier classifierBehavior equals: nil.
	self assert: behavior compositeOwner equals: nil
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testOneToOneCompositeSubsetPairAndOccupiedReassignment [

	| package tp1 tp2 elem1 elem2 |
	package := OPUMLTestContainer new.
	tp1 := OPUMLTestContainer new.
	tp2 := OPUMLTestContainer new.
	elem1 := OPUMLTestContainer new.
	elem2 := OPUMLTestContainer new.

	package packagedElements add: elem1.
	tp1 ownedParameteredElement: elem1.
	self assertEmpty: package packagedElements.
	self assert: tp1 ownedParameteredElement identicalTo: elem1.
	self assert: tp1 parameteredElement identicalTo: elem1.
	self assert: elem1 owningTemplateParameter identicalTo: tp1.
	self assert: elem1 templateParameter identicalTo: tp1.
	self assert: elem1 compositeOwner identicalTo: tp1.
	self assert: elem1 compositeOwnerProperty equals: #ownedParameteredElement:.

	"Idempotent re-assignment"
	tp1 ownedParameteredElement: elem1.
	self assert: tp1 ownedParameteredElement identicalTo: elem1.
	self assert: elem1 compositeOwner identicalTo: tp1.

	"Assign elem2 to tp2 via opposite side"
	elem2 owningTemplateParameter: tp2.
	self assert: tp2 ownedParameteredElement identicalTo: elem2.
	self assert: tp2 parameteredElement identicalTo: elem2.
	self assert: elem2 owningTemplateParameter identicalTo: tp2.
	self assert: elem2 templateParameter identicalTo: tp2.
	self assert: elem2 compositeOwner identicalTo: tp2.

	"Replace tp1 ownedParameteredElement with already-occupied elem2"
	tp1 ownedParameteredElement: elem2.
	self assert: tp1 ownedParameteredElement identicalTo: elem2.
	self assert: tp1 parameteredElement identicalTo: elem2.
	self assert: elem2 owningTemplateParameter identicalTo: tp1.
	self assert: elem2 templateParameter identicalTo: tp1.
	self assert: elem2 compositeOwner identicalTo: tp1.
	self assert: tp2 ownedParameteredElement equals: nil.
	self assert: tp2 parameteredElement equals: nil.
	self assert: elem1 owningTemplateParameter equals: nil.
	self assert: elem1 templateParameter equals: nil.
	self assert: elem1 compositeOwner equals: nil.

	"Asymmetric removal of subset keeps superset"
	tp1 ownedParameteredElement: nil.
	self assert: tp1 ownedParameteredElement equals: nil.
	self assert: elem2 owningTemplateParameter equals: nil.
	self assert: elem2 compositeOwner equals: nil.
	self assert: tp1 parameteredElement identicalTo: elem2.
	self assert: elem2 templateParameter identicalTo: tp1.

	"Superset clear cascades subset and composite ownership"
	tp1 ownedParameteredElement: elem2.
	elem2 templateParameter: nil.
	self assert: elem2 templateParameter equals: nil.
	self assert: elem2 owningTemplateParameter equals: nil.
	self assert: tp1 parameteredElement equals: nil.
	self assert: tp1 ownedParameteredElement equals: nil.
	self assert: elem2 compositeOwner equals: nil
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testPolymorphicSubsetSelectorsDispatchOnExtensionSubclass [

	| extension end |
	extension := OPUMLTestExtension new.
	end := OPUMLTestProperty new.
	extension ownedEnd: end.
	self assert: extension ownedEnd identicalTo: end.
	self assert: extension memberEnds asArray equals: { end }.
	self assert: end association identicalTo: extension.
	self assert: end compositeOwner identicalTo: extension.
	self assert: end compositeOwnerProperty equals: #ownedEnd:.
	self assert: end compositeOwnerIsNamespaceMember description: 'Extension ownedEnd is a namespace-member slot'.

	extension ownedEnd: nil.
	self assert: extension ownedEnd equals: nil.
	self assert: extension memberEnds asArray equals: { end }.
	self assert: end association identicalTo: extension.
	self assert: end compositeOwner equals: nil.

	extension ownedEnd: end.
	extension memberEnds remove: end.
	self assertEmpty: extension memberEnds.
	self assert: extension ownedEnd equals: nil.
	self assert: end association equals: nil.
	self assert: end compositeOwner equals: nil
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testPostCopyIsolationPreservesOriginalCompositeOwnership [

	| package child packageCopy childCopy |
	package := OPUMLTestContainer new.
	child := OPUMLTestCompositeElement new.
	package packagedElements add: child.
	packageCopy := package copy.
	childCopy := child copy.
	self assertEmpty: packageCopy packagedElements.
	self assert: package packagedElements asArray equals: { child }.
	self assert: child compositeOwner identicalTo: package.
	self assert: child compositeOwnerProperty equals: #packagedElements.
	self assert: childCopy compositeOwner equals: nil.
	self assert: childCopy compositeOwnerProperty equals: nil.
	self deny: childCopy compositeOwnerIsNamespaceMember description: 'Copied element must clear compositeOwnerIsNamespaceMember'
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testReplaceAllWithPreservesSubsetsOnReorderAndCascadesOnRemoval [

	| association end1 end2 end3 |
	association := OPUMLTestAssociation new.
	end1 := OPUMLTestProperty new.
	end2 := OPUMLTestProperty new.
	end3 := OPUMLTestProperty new.
	association ownedEnds add: end1.
	association navigableOwnedEnds add: end1.
	association memberEnds add: end2.
	self assert: association memberEnds asArray equals: {
			end1.
			end2 }.

	"Pure reorder (switchSourceAndTarget): preserves ownedEnds, navigableOwnedEnds, owningAssociation, and compositeOwner"
	association memberEnds: {
			end2.
			end1 }.
	self assert: association memberEnds asArray equals: {
			end2.
			end1 }.
	self assert: association ownedEnds asArray equals: { end1 }.
	self assert: association navigableOwnedEnds asArray equals: { end1 }.
	self assert: end1 owningAssociation identicalTo: association.
	self assert: end1 compositeOwner identicalTo: association.

	"Mixed remove + add + reorder: removed end1 cascades, retained end2 stays, new end3 attaches"
	association memberEnds: {
			end3.
			end2 }.
	self assert: association memberEnds asArray equals: {
			end3.
			end2 }.
	self assertEmpty: association ownedEnds.
	self assertEmpty: association navigableOwnedEnds.
	self assert: end1 owningAssociation equals: nil.
	self assert: end1 association equals: nil.
	self assert: end1 compositeOwner equals: nil.
	self assert: end2 association identicalTo: association.
	self assert: end3 association identicalTo: association.

	"XMI load order (<ownedEnd> before memberEnd attribute): adds source before ownedEnd and preserves ownedEnd"
	association := OPUMLTestAssociation new.
	end1 := OPUMLTestProperty new.
	end2 := OPUMLTestProperty new.
	association ownedEnds add: end2.
	association memberEnds: {
			end1.
			end2 }.
	self assert: association memberEnds asArray equals: {
			end1.
			end2 }.
	self assert: association ownedEnds asArray equals: { end2 }.
	self assert: end2 owningAssociation identicalTo: association.
	self assert: end2 compositeOwner identicalTo: association
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testToOneNonNavigableSubsettingOwnedDefaultAndDefault [

	| property default1 default2 |
	property := OPUMLTestProperty new.
	default1 := OPUMLTestCompositeElement new.
	default2 := OPUMLTestCompositeElement new.
	property ownedDefault: default1.
	self assert: property ownedDefault identicalTo: default1.
	self assert: property default identicalTo: default1.
	self assert: default1 compositeOwner identicalTo: property.
	self assert: default1 compositeOwnerProperty equals: #ownedDefault:.
	self deny: default1 compositeOwnerIsNamespaceMember description: 'ownedDefault is not a namespace-member slot'.

	"Replacing ownedDefault directly preserves new value during superset propagation"
	property ownedDefault: default2.
	self assert: property ownedDefault identicalTo: default2.
	self assert: property default identicalTo: default2.
	self assert: default1 compositeOwner equals: nil.
	self assert: default2 compositeOwner identicalTo: property.

	"Asymmetric removal of ownedDefault keeps default"
	property ownedDefault: nil.
	self assert: property ownedDefault equals: nil.
	self assert: property default identicalTo: default2.
	self assert: default2 compositeOwner equals: nil.

	"Replacing or clearing superset default cascades ownedDefault"
	property ownedDefault: default1.
	property default: default2.
	self assert: property default identicalTo: default2.
	self assert: property ownedDefault equals: nil.
	self assert: default1 compositeOwner equals: nil.

	property ownedDefault: default2.
	property default: nil.
	self assert: property default equals: nil.
	self assert: property ownedDefault equals: nil.
	self assert: default2 compositeOwner equals: nil
]

{ #category : 'tests' }
OPUMLSubsettingAndCompositeLinksTest >> testToOneSubsettingPropertyOwningAssociationAndAssociation [

	| association1 association2 end |
	association1 := OPUMLTestAssociation new.
	association2 := OPUMLTestAssociation new.
	end := OPUMLTestProperty new.
	end owningAssociation: association1.
	self assert: end owningAssociation identicalTo: association1.
	self assert: end association identicalTo: association1.
	self assert: association1 ownedEnds asArray equals: { end }.
	self assert: association1 memberEnds asArray equals: { end }.
	self assert: end compositeOwner identicalTo: association1.

	"Asymmetric removal keeps association and memberEnds"
	end owningAssociation: nil.
	self assert: end owningAssociation equals: nil.
	self assert: end association identicalTo: association1.
	self assertEmpty: association1 ownedEnds.
	self assert: association1 memberEnds asArray equals: { end }.
	self assert: end compositeOwner equals: nil.

	"Re-assigning owningAssociation to another association moves both ownedEnds and memberEnds"
	end owningAssociation: association1.
	end owningAssociation: association2.
	self assertEmpty: association1 ownedEnds.
	self assertEmpty: association1 memberEnds.
	self assert: association2 ownedEnds asArray equals: { end }.
	self assert: association2 memberEnds asArray equals: { end }.
	self assert: end owningAssociation identicalTo: association2.
	self assert: end association identicalTo: association2.
	self assert: end compositeOwner identicalTo: association2.

	"Changing superset association cascades owningAssociation"
	end association: association1.
	self assertEmpty: association2 ownedEnds.
	self assertEmpty: association2 memberEnds.
	self assert: association1 memberEnds asArray equals: { end }.
	self assertEmpty: association1 ownedEnds.
	self assert: end owningAssociation equals: nil.
	self assert: end association identicalTo: association1.
	self assert: end compositeOwner equals: nil
]
